import 'dart:async';
import 'package:flutter/material.dart';

class FocusProvider extends ChangeNotifier {
  // Timer variables
  static const int _defaultWorkTime = 25 * 60; // 25 minutes in seconds
  int _timeLeft = _defaultWorkTime;
  bool _isRunning = false;
  Timer? _timer;

  // Task list variables
  List<String> _tasks = [];

  // Getters
  int get timeLeft => _timeLeft;
  bool get isRunning => _isRunning;
  List<String> get tasks => _tasks;

  // Format time for UI display (e.g., "25:00")
  String get formattedTime {
    int minutes = _timeLeft ~/ 60;
    int seconds = _timeLeft % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  // --- Timer Logic ---
  void startTimer() {
    if (_isRunning) return;

    _isRunning = true;
    notifyListeners();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        _timeLeft--;
        notifyListeners();
      } else {
        stopTimer();
        // Here you would typically trigger an alarm or notification
      }
    });
  }

  void pauseTimer() {
    _isRunning = false;
    _timer?.cancel();
    notifyListeners();
  }

  void stopTimer() {
    pauseTimer();
    _timeLeft = _defaultWorkTime;
    notifyListeners();
  }

  // --- Task Logic ---
  void addTask(String task) {
    if (task.isNotEmpty) {
      _tasks.add(task);
      notifyListeners();
    }
  }

  void removeTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}
