import 'package:flutter/services.dart';

class NativeBridge {
  // Create a unique channel name
  static const platform = MethodChannel('com.focusguard.app/blocker');

  // Function to send blocked apps to Android
  static Future<void> updateBlockedApps(List<String> packageNames) async {
    try {
      await platform.invokeMethod('setBlockedApps', {'apps': packageNames});
      print("Successfully sent blocked apps to Android");
    } on PlatformException catch (e) {
      print("Failed to update blocked apps: '${e.message}'.");
    }
  }

  // Function to prompt the user to enable Accessibility permissions
  static Future<void> requestAccessibilityPermission() async {
    try {
      await platform.invokeMethod('requestAccessibility');
    } on PlatformException catch (e) {
      print("Failed to request permission: '${e.message}'.");
    }
  }
}
