package com.example.test_project

import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.GeneratedPluginRegistrant

class MainActivity: FlutterActivity() {
    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        GeneratedPluginRegistrant.registerWith(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "flavor").setMethodCallHandler { call, result ->
            if (call.method == "getFlavor") {
                val packageName = applicationContext.packageName
                val flavor = when {
                    packageName.endsWith(".dev") -> "dev"
                    else -> "prod"
                }
                result.success(flavor)
            } else {
                result.notImplemented()
            }
        }
    }
}