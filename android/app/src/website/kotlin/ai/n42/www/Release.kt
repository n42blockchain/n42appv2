package ai.n42.www

import java.io.InputStream
import java.io.OutputStream
import java.security.MessageDigest
import org.json.JSONObject

data class Release(val code: Long, val size: Long, val sha256: String,
                   val required: Boolean = false, val delta: Release? = null) {
  companion object {
    fun parse(json: String, installed: Long, bucket: Int = 0): Release? {
      val data = JSONObject(json)
      val code = data.get("code").toString().toLong()
      val size = data.get("size").toString().toLong()
      val hash = data.getString("sha256")
      require(code in 1L..2100000000L && size in 1L..1610612736L && hash.matches(Regex("[0-9a-f]{64}")))
      val rollout = if (data.has("rollout")) data.get("rollout").toString().toInt() else 100
      val minimum = if (data.has("minCode")) data.get("minCode").toString().toLong() else 0L
      require(rollout in 0..100 && bucket in 0..99 && minimum in 0L..code)
      if (code <= installed || bucket >= rollout) return null
      val delta = data.optJSONObject("delta")?.let {
        val bytes = it.optLong("size", 0)
        val digest = it.optString("sha256")
        if (it.optLong("fromCode") == installed && bytes in 1 until size &&
            digest.matches(Regex("[0-9a-f]{64}"))) Release(installed, bytes, digest) else null
      }
      return Release(code, size, hash, installed < minimum, delta)
    }
  }

  fun matches(name: String, expected: String, version: Long, signing: Set<String>, installed: Set<String>) =
    name == expected && version == code && installed.isNotEmpty() && signing == installed

  fun copyChecked(input: InputStream, output: OutputStream?, cancelled: () -> Boolean = { false }) {
    val digest = MessageDigest.getInstance("SHA-256")
    val buf = ByteArray(65536)
    var total = 0L
    while (true) {
      check(!cancelled())
      val n = input.read(buf)
      if (n < 0) break
      total += n
      require(total <= size)
      digest.update(buf, 0, n)
      output?.write(buf, 0, n)
    }
    require(total == size && digest.digest().joinToString("") { "%02x".format(it) } == sha256)
  }
}
