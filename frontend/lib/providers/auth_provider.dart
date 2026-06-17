import 'package:flutter/material.dart';
import '../core/utils/secure_storage.dart';
import '../services/auth_service.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  AuthStatus _status = AuthStatus.unknown;
  String _userName = '';
  String _userEmail = '';
  String _userRole = '';
  String _userId = '';
  bool _isLoading = false;

  AuthStatus get status => _status;
  String get userName => _userName;
  String get userEmail => _userEmail;
  String get userRole => _userRole;
  String get userId => _userId;
  bool get isLoading => _isLoading;

  bool get isAdmin => _userRole == 'ADMIN' || _userRole == 'SUPER_ADMIN';
  bool get isSuperAdmin => _userRole == 'SUPER_ADMIN';
  bool get isFieldStaff => _userRole == 'FIELD_STAFF';
  bool get isCustomer => _userRole == 'CUSTOMER';

  Future<void> checkAuth() async {
    final loggedIn = await AuthService.isLoggedIn();
    if (loggedIn) {
      await _loadUserInfo();
      _status = AuthStatus.authenticated;
    } else {
      _status = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }

  Future<bool> login() async {
    _isLoading = true;
    notifyListeners();

    final success = await AuthService.login();
    if (success) {
      await _loadUserInfo();
      _status = AuthStatus.authenticated;
    }

    _isLoading = false;
    notifyListeners();
    return success;
  }

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    await AuthService.logout();
    _status = AuthStatus.unauthenticated;
    _userName = '';
    _userEmail = '';
    _userRole = '';
    _userId = '';

    _isLoading = false;
    notifyListeners();
  }

  Future<void> _loadUserInfo() async {
    _userName = await SecureStorage.getUserName() ?? '';
    _userEmail = await SecureStorage.getUserEmail() ?? '';
    _userRole = await SecureStorage.getUserRole() ?? '';
    _userId = await SecureStorage.getUserId() ?? '';
  }
}
