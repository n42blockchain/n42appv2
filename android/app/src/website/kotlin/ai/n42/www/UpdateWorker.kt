package ai.n42.www

import androidx.lifecycle.Lifecycle
import androidx.lifecycle.ProcessLifecycleOwner
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageInstaller
import android.os.Build
import androidx.work.Constraints
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.NetworkType
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.Worker
import androidx.work.WorkerParameters
import java.io.File
import java.util.concurrent.TimeUnit

internal const val JOB = "n42-website-updates"

internal fun schedule(context: Context, enabled: Boolean) {
  val manager = WorkManager.getInstance(context)
  if (!enabled) {
    manager.cancelUniqueWork(JOB)
    return
  }
  val constraints = Constraints.Builder().setRequiredNetworkType(NetworkType.UNMETERED)
    .setRequiresBatteryNotLow(true).setRequiresStorageNotLow(true).build()
  val request = PeriodicWorkRequestBuilder<UpdateWorker>(12, TimeUnit.HOURS)
    .setConstraints(constraints).build()
  manager.enqueueUniquePeriodicWork(JOB, ExistingPeriodicWorkPolicy.KEEP, request)
}

class UpdateWorker(context: Context, params: WorkerParameters) : Worker(context, params) {
  override fun doWork(): Result {
    val connectivity = applicationContext.getSystemService(android.net.ConnectivityManager::class.java)
    val network = connectivity.activeNetwork ?: return Result.retry()
    val caps = connectivity.getNetworkCapabilities(network) ?: return Result.retry()
    if (!caps.hasTransport(android.net.NetworkCapabilities.TRANSPORT_WIFI) ||
        !caps.hasCapability(android.net.NetworkCapabilities.NET_CAPABILITY_NOT_METERED)) return Result.retry()
    val updates = Updates(applicationContext, network)
    if (!updates.enabled) return Result.success()
    return try {
      synchronized(Updates.lock) {
        val file = updates.prepare { isStopped || !updates.enabled } ?: return Result.success()
        if (Build.VERSION.SDK_INT >= 31 && canInstall(updates)) install(updates, file)
      }
      Result.success()
    } catch (_: Exception) {
      if (runAttemptCount < 3) Result.retry() else Result.success()
    }
  }

  private fun canInstall(updates: Updates): Boolean {
    return !ProcessLifecycleOwner.get().lifecycle.currentState.isAtLeast(Lifecycle.State.STARTED) &&
      !isStopped && updates.enabled && updates.allowed &&
      updates.prefs.getLong("manual", 0) != updates.prefs.getLong("ready", 0)
  }

  @androidx.annotation.RequiresApi(31)
  private fun install(updates: Updates, file: File) {
    val installer = applicationContext.packageManager.packageInstaller
    if (installer.mySessions.any { it.appPackageName == applicationContext.packageName }) return
    val params = PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL)
    params.setAppPackageName(applicationContext.packageName)
    params.setRequireUserAction(PackageInstaller.SessionParams.USER_ACTION_NOT_REQUIRED)
    params.setSize(file.length())
    val id = installer.createSession(params)
    try {
      installer.openSession(id).use { session ->
        session.openWrite("base.apk", 0, file.length()).use { out ->
          file.inputStream().use { input ->
            val prefs = updates.prefs
            Release(prefs.getLong("ready", 0), prefs.getLong("size", 0),
              checkNotNull(prefs.getString("hash", null))).copyChecked(input, out) {
              isStopped || !updates.enabled
            }
          }
          session.fsync(out)
        }
        val latest = updates.latest()
        check(latest != null && latest.code == updates.prefs.getLong("ready", 0) &&
          latest.sha256 == updates.prefs.getString("hash", ""))
        check(canInstall(updates))
        val result = Intent(applicationContext, InstallResult::class.java)
          .putExtra("version", updates.prefs.getLong("ready", 0))
        val callback = PendingIntent.getBroadcast(applicationContext, id, result,
          PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_MUTABLE)
        session.commit(callback.intentSender)
      }
    } catch (e: Exception) {
      runCatching { installer.abandonSession(id) }
      throw e
    }
  }
}

// Never open an installer over another app. Defer confirmation to the next foreground visit.
class InstallResult : BroadcastReceiver() {
  override fun onReceive(context: Context, intent: Intent) {
    val status = intent.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE)
    if (status == PackageInstaller.STATUS_SUCCESS) return
    Updates(context).prefs.edit().putLong("manual", intent.getLongExtra("version", 0)).apply()
    if (status == PackageInstaller.STATUS_PENDING_USER_ACTION) {
      val id = intent.getIntExtra(PackageInstaller.EXTRA_SESSION_ID, -1)
      runCatching { context.packageManager.packageInstaller.abandonSession(id) }
    }
  }
}
