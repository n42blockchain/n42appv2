package ai.n42.www

import androidx.lifecycle.DefaultLifecycleObserver
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleOwner
import com.google.android.play.core.appupdate.AppUpdateManagerFactory
import com.google.android.play.core.appupdate.AppUpdateOptions
import com.google.android.play.core.install.model.AppUpdateType
import com.google.android.play.core.install.model.UpdateAvailability
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

internal object UpdateChannel {
    fun register(activity: FlutterFragmentActivity, messenger: BinaryMessenger) {
        val manager = AppUpdateManagerFactory.create(activity)
        val options = AppUpdateOptions.newBuilder(AppUpdateType.IMMEDIATE).build()
        var prompted = false
        var running = false
        fun checkUpdate(manual: Boolean, done: (Boolean) -> Unit) {
            manager.appUpdateInfo.addOnCompleteListener { task ->
                val info = if (task.isSuccessful) task.result else null
                val available = info?.updateAvailability() == UpdateAvailability.UPDATE_AVAILABLE
                val resume = info?.updateAvailability() == UpdateAvailability.DEVELOPER_TRIGGERED_UPDATE_IN_PROGRESS
                if (info == null || running || !activity.lifecycle.currentState.isAtLeast(Lifecycle.State.RESUMED) ||
                    !(resume || available && (manual || !prompted && info.updatePriority() >= 4)) ||
                    !info.isUpdateTypeAllowed(options)) {
                    done(running)
                    return@addOnCompleteListener
                }
                prompted = true
                running = true
                try {
                    manager.startUpdateFlow(info, activity, options).addOnCompleteListener {
                        running = false
                        done(it.isSuccessful)
                    }
                } catch (_: Exception) {
                    running = false
                    done(false)
                }
            }
        }
        activity.lifecycle.addObserver(object : DefaultLifecycleObserver {
            override fun onResume(owner: LifecycleOwner) {
                if (!running) checkUpdate(false) {}
            }
        })
        MethodChannel(messenger, "ai.n42.www/updates").setMethodCallHandler { call, result ->
            when (call.method) {
                "status" -> result.success(mapOf("channel" to "play"))
                "playUpdate" -> checkUpdate(true) { result.success(it) }
                else -> result.notImplemented()
            }
        }
    }
}
