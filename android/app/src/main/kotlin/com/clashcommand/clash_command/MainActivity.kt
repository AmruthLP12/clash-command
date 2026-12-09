package com.clashcommand.clash_command

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Flutter plays the system touch "click" on every InkWell/tab tap via the
        // decor view. The app has its own Sound Effects switch, so mute that one.
        window.decorView.isSoundEffectsEnabled = false
    }
}
