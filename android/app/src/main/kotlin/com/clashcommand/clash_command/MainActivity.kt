package com.clashcommand.clash_command

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Flutter plays the system touch "click" on every InkWell/tab tap via the
        // decor view. The app has its own Sound Effects switch, so mute that one.
        window.decorView.isSoundEffectsEnabled = false
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "clash_command/launcher")
            .setMethodCallHandler { call, result ->
                if (call.method != "openGame") return@setMethodCallHandler result.notImplemented()
                val pkg = "com.supercell.clashofclans"
                val intent = packageManager.getLaunchIntentForPackage(pkg)
                    ?: Intent(Intent.ACTION_VIEW, Uri.parse("market://details?id=$pkg"))
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                try {
                    startActivity(intent)
                    result.success(true)
                } catch (e: Exception) {
                    result.success(false)
                }
            }
    }
}
