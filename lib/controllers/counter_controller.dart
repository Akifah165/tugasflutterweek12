import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CounterController extends ChangeNotifier {
  int _counter = 0;
  int get counter => _counter;

  CounterController() {
    _loadCounter();
  }

  Future<void> _loadCounter() async {
    final prefs = await SharedPreferences.getInstance();
    _counter = prefs.getInt("counter") ?? 0;
    notifyListeners();
  }

  Future<void> increment() async {
    _counter++;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt("counter", _counter);
  }
}
