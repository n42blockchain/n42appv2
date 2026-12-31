package ai.n42.www

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.provider.Settings
import androidx.core.content.FileProvider
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executors

class UpdateProvider : FileProvider()

internal object UpdateChannel {
    private val io = Executors.newSingleThreadExecutor()

    fun register(activity: Activity, messenger: BinaryMessenger) {
        val context = activity.applicationContext
        MethodChannel(messenger, "ai.n42.www/updates").setMethodCallHandler { call, result ->
            try {
                val updates = Updates(context)
                when (call.method) {
                    "status" -> result.success(mapOf(
                        "channel" to "website",
                        "enabled" to updates.enabled,
                        "allowed" to updates.allowed,
                        "required" to (updates.ready && updates.prefs.getBoolean("required", false)),
                        "ready" to if (updates.ready) updates.prefs.getLong("ready", 0) else 0,
                    ))
                    "minimum" -> io.execute {
                        val required = runCatching { updates.latest()?.required == true }.getOrDefault(false)
                        activity.runOnUiThread { result.success(required) }
                    }
                    "configure" -> {
                        val enabled = call.arguments as Boolean
                        updates.prefs.edit().putBoolean("enabled", enabled).apply()
                        schedule(context, enabled)
                        result.success(null)
                    }
                    "permission" -> {
                        if (!updates.allowed) {
                            activity.startActivity(Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                                Uri.parse("package:" + context.packageName)))
                        }
                        result.success(null)
                    }
                    "check", "install" -> io.execute {
                        val install = call.method == "install"
                        val file = runCatching {
                            if (install) checkNotNull(updates.confirm()) else updates.prepare()
                        }
                        activity.runOnUiThread {
                            try {
                                val apk = file.getOrThrow()
                                if (install) {
                                    check(updates.allowed && activity.hasWindowFocus() &&
                                        !activity.isFinishing && !activity.isDestroyed)
                                    val uri = FileProvider.getUriForFile(context,
                                        context.packageName + ".update", checkNotNull(apk))
                                    activity.startActivity(Intent(Intent.ACTION_VIEW)
                                        .setDataAndType(uri, "application/vnd.android.package-archive")
                                        .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION))
                                }
                                result.success(apk != null)
                            } catch (_: Exception) {
                                result.error("update_failed", null, null)
                            }
                        }
                    }
                    else -> result.notImplemented()
                }
            } catch (_: Exception) {
                result.error("update_unavailable", null, null)
            }
        }
    }
}
