import 'package:flutter/material.dart';

class AdvisoryProvider with ChangeNotifier {
  bool _isUnlocked = false;

  bool get isUnlocked => _isUnlocked;

  void unlockAdvisory() {
    _isUnlocked = true;
    notifyListeners();
  }
}
