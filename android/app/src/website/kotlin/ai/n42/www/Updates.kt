package ai.n42.www

import android.content.Context
import android.content.pm.PackageInfo
import android.content.pm.PackageManager
import android.os.Build
import androidx.core.content.pm.PackageInfoCompat
import java.io.File
import java.io.InputStream
import java.io.FileOutputStream
import java.net.URL
import javax.net.ssl.HttpsURLConnection

internal class Updates(val context: Context) {
  val prefs = context.getSharedPreferences("n42-updates", Context.MODE_PRIVATE)
  private val pm = context.packageManager
  private val flags = if (Build.VERSION.SDK_INT >= 28) PackageManager.GET_SIGNING_CERTIFICATES else PackageManager.GET_SIGNATURES
  private val installed = pm.getPackageInfo(context.packageName, flags)
  private val current = PackageInfoCompat.getLongVersionCode(installed)
  private val dir = File(context.cacheDir, "n42-updates")
  private val verified = File(dir, "verified")
  private val apk = File(verified, "n42.apk")
  private val base = "https://api.n42.world/updates/android/"
  val allowed get() = pm.canRequestPackageInstalls()
  val enabled get() = prefs.getBoolean("enabled", false)
  val ready get() = apk.isFile && prefs.getLong("ready", 0) > current

  private fun <T> fetch(path: String, offset: Long = 0, read: (InputStream, Boolean) -> T): T {
    val connection = URL(base + path).openConnection() as HttpsURLConnection
    try {
      connection.instanceFollowRedirects = false
      connection.connectTimeout = 10000
      connection.readTimeout = 30000
      connection.useCaches = false
      connection.setRequestProperty("Accept-Encoding", "identity")
      if (offset > 0) connection.setRequestProperty("Range", "bytes=$offset-")
      val partial = connection.responseCode == 206 && offset > 0 &&
        connection.getHeaderField("Content-Range")?.startsWith("bytes $offset-") == true
      check(connection.responseCode == 200 || partial)
      return connection.inputStream.use { read(it, partial) }
    } finally {
      connection.disconnect()
    }
  }

  private fun signers(info: PackageInfo): Set<String> {
    val signatures = if (Build.VERSION.SDK_INT >= 28) info.signingInfo?.apkContentsSigners else info.signatures
    return signatures.orEmpty().map { it.toCharsString() }.toSet()
  }

  private fun verify(file: File, release: Release) {
    val info = checkNotNull(pm.getPackageArchiveInfo(file.path, flags))
    check(release.matches(info.packageName, context.packageName, PackageInfoCompat.getLongVersionCode(info),
      signers(info), signers(installed)))
  }

  fun cached(): File? = synchronized(lock) {
    if (!ready) return@synchronized null
    val release = Release(prefs.getLong("ready", 0), prefs.getLong("size", 0), prefs.getString("hash", "")!!)
    verify(apk, release)
    apk.inputStream().use { release.copyChecked(it, null) }
    apk
  }

  // Serialize foreground and scheduled downloads. Publish only a verified file.
  fun prepare(cancelled: () -> Boolean = { false }): File? = synchronized(lock) {
    val release = fetch("latest.json") { stream, _ ->
      val bytes = ByteArray(4097)
      var n = 0
      while (n < bytes.size) {
        val count = stream.read(bytes, n, bytes.size - n)
        if (count < 0) break
        n += count
      }
      require(n < bytes.size)
      Release.parse(String(bytes, 0, n, Charsets.UTF_8), current)
    }
    if (cancelled()) return@synchronized null
    if (release == null) {
      apk.delete()
      prefs.edit().remove("ready").apply()
      return@synchronized null
    }
    if (prefs.getLong("ready", 0) != release.code || !apk.isFile || apk.length() != release.size || prefs.getString("hash", "") != release.sha256) {
      check(verified.mkdirs() || verified.isDirectory)
      // Preserve interrupted downloads across WorkManager time limits.
      val temp = File(dir, "${release.sha256}.part")
      dir.listFiles()?.filter { it.name.endsWith(".part") && it != temp }?.forEach { it.delete() }
      check(dir.usableSpace + temp.length() > release.size * 2)
      if (temp.length() < release.size) {
        fetch("n42-${release.code}.apk", temp.length()) { input, append ->
          FileOutputStream(temp, append).use { output ->
            val buffer = ByteArray(65536)
            var total = if (append) temp.length() else 0L
            while (true) {
              check(!cancelled())
              val count = input.read(buffer)
              if (count < 0) break
              total += count
              require(total <= release.size)
              output.write(buffer, 0, count)
            }
            check(total == release.size)
          }
        }
      }
      try {
        temp.inputStream().use { release.copyChecked(it, null, cancelled) }
        verify(temp, release)
      } catch (e: Exception) {
        if (!cancelled()) temp.delete()
        throw e
      }
      if (cancelled()) return@synchronized null
      check(temp.renameTo(apk))
      prefs.edit().putLong("ready", release.code).putLong("size", release.size)
        .putString("hash", release.sha256).apply()
    } else {
      try {
        cached()
      } catch (e: Exception) {
        apk.delete()
        throw e
      }
    }
    apk
  }

  companion object { val lock = Any() }
}
