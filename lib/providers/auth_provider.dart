import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../services/mock_data_service.dart';

class AuthProvider with ChangeNotifier {
  User? _currentUser;
  bool _isAuthenticated = false;
  final List<User> _users = MockDataService.getMockUsers();

  User? get currentUser => _currentUser;
  bool get isAuthenticated => _isAuthenticated;
  UserRole? get userRole => _currentUser?.role;

  // Check if user has specific role
  bool hasRole(UserRole role) {
    return _currentUser?.role == role;
  }

  // Check if user is admin or staff
  bool canManageProducts() {
    return _currentUser?.role == UserRole.admin ||
        _currentUser?.role == UserRole.staff;
  }

  // Login method
  Future<bool> login(String username, String password) async {
    try {
      final user = _users.firstWhere(
        (u) => u.username == username && u.password == password,
        orElse: () => throw Exception('Invalid credentials'),
      );

      _currentUser = user;
      _isAuthenticated = true;

      // Save session
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userId', user.id);
      await prefs.setString('username', user.username);

      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  // Logout method
  Future<void> logout() async {
    _currentUser = null;
    _isAuthenticated = false;

    // Clear session
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userId');
    await prefs.remove('username');

    notifyListeners();
  }

  // Auto-login on app start
  Future<void> tryAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey('userId')) {
      return;
    }

    final userId = prefs.getString('userId');
    final user = _users.firstWhere(
      (u) => u.id == userId,
      orElse: () => throw Exception('User not found'),
    );

    _currentUser = user;
    _isAuthenticated = true;
    notifyListeners();
  }
}
