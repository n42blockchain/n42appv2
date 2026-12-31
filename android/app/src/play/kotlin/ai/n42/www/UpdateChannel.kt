package ai.n42.www

import android.app.Activity
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

internal object UpdateChannel {
    fun register(activity: Activity, messenger: BinaryMessenger) {
        MethodChannel(messenger, "ai.n42.www/updates").setMethodCallHandler { call, result ->
            if (call.method == "status") result.success(mapOf("channel" to "play"))
            else result.notImplemented()
        }
    }
}
