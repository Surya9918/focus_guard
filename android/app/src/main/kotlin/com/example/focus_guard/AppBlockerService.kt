package com.example.focus_guard

import android.accessibilityservice.AccessibilityService
import android.content.Context
import android.view.accessibility.AccessibilityEvent
import android.widget.Toast

class AppBlockerService : AccessibilityService() {

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (event == null || event.eventType != AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) return

        // Get the package name of the app the user just opened
        val packageName = event.packageName?.toString() ?: return

        // Read the blocked list from SharedPreferences
        val sharedPref = getSharedPreferences("FocusGuardPrefs", Context.MODE_PRIVATE)
        val blockedApps = sharedPref.getStringSet("blocked_apps", setOf()) ?: setOf()

        // If the opened app is in the blocked list...
        if (blockedApps.contains(packageName)) {
            
            // 1. Force the phone to go back to the Home Screen immediately
            performGlobalAction(GLOBAL_ACTION_HOME)
            
            // 2. Show a toast message
            Toast.makeText(applicationContext, "FocusGuard blocked this app!", Toast.LENGTH_SHORT).show()
        }
    }

    override fun onInterrupt() {
        // Required method, but usually left empty
    }
}