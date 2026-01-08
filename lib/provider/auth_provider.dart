import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  String? _username;
  String? _role;

  bool get isLoggedIn => _username != null;

  String get username => _username ?? '';
  String get role => _role ?? 'unknown';

  String get roleLabel {
    if (!isLoggedIn) return 'No Login';
    return _role == 'store' ? 'Store' : 'Customer';
  }

  bool login(String username, String password) {
    if (username == 'customer' && password == '1234') {
      _username = username;
      _role = 'customer';
      notifyListeners();
      return true;
    }
    if (username == 'store' && password == '1234') {
      _username = username;
      _role = 'store';
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _username = null;
    _role = null;
    notifyListeners();
  }
}



