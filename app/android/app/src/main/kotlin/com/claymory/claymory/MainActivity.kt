package com.claymory.claymory

import android.content.Intent
import android.net.Uri
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.claymory/app_settings",
        ).setMethodCallHandler { call, result ->
            if (call.method == "open") {
                openAppSettings()
                result.success(null)
            } else {
                result.notImplemented()
            }
        }
    }

    /** Відкриває сторінку Claymory в налаштуваннях, де вмикають камеру. */
    private fun openAppSettings() {
        val page = Uri.fromParts("package", packageName, null)
        startActivity(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, page))
    }
}
