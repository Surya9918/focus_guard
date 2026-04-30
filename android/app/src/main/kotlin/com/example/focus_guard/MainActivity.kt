package com.example.focus_guard // Replace with your actual package name

import android.content.Context
import android.content.Intent
import android.provider.Settings
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.focusguard.app/blocker"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "setBlockedApps" -> {
                    val apps = call.argument<List<String>>("apps") ?: listOf()
                    saveBlockedApps(apps)
                    result.success(null)
                }
                "requestAccessibility" -> {
                    // Opens Android settings so the user can enable your service
                    val intent = Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS)
                    startActivity(intent)
                    result.success(null)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    private fun saveBlockedApps(apps: List<String>) {
        val sharedPref = getSharedPreferences("FocusGuardPrefs", Context.MODE_PRIVATE)
        with (sharedPref.edit()) {
            putStringSet("blocked_apps", apps.toSet())
            apply()
        }
    }
}