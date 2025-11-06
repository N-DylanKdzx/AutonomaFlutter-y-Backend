import 'package:flutter/material.dart';
import '../models/usuario.dart';
import '../models/auth_response.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';

enum AuthStatus { initial, authenticated, unauthenticated, loading }

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final StorageService _storage = StorageService();

  AuthStatus _status = AuthStatus.initial;
  Usuario? _usuario;
  String? _errorMessage;
  bool _isLoading = false;

  // Getters
  AuthStatus get status => _status;
  Usuario? get usuario => _usuario;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  // Check auth status on app start
  Future<void> checkAuthStatus() async {
    _setLoading(true);
    try {
      final isAuth = await _authService.isAuthenticated();
      if (isAuth) {
        _usuario = await _authService.getCurrentUser();
        _status = AuthStatus.authenticated;
      } else {
        _status = AuthStatus.unauthenticated;
      }
    } catch (e) {
      _status = AuthStatus.unauthenticated;
      print('Error checking auth: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Login
  Future<bool> login(String username, String password, bool rememberMe) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await _authService.login(username, password);
      final usuario = response.toUsuario();

      await _authService.saveAuthData(response.token, usuario);
      await _storage.saveRememberMe(rememberMe);

      _usuario = usuario;
      _status = AuthStatus.authenticated;
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _status = AuthStatus.unauthenticated;
      _setLoading(false);
      notifyListeners();
      return false;
    }
  }

  // Register
  Future<bool> register(String username, String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await _authService.register(username, email, password);

      if (response.success) {
        _setLoading(false);
        notifyListeners();
        return true;
      } else {
        _errorMessage = response.message;
        _setLoading(false);
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _setLoading(false);
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    _setLoading(true);
    try {
      await _authService.logout();
      _usuario = null;
      _status = AuthStatus.unauthenticated;
    } catch (e) {
      print('Error during logout: $e');
    } finally {
      _setLoading(false);
      notifyListeners();
    }
  }

  // Update user info
  void updateUser(Usuario usuario) {
    _usuario = usuario;
    _storage.saveUser(usuario);
    notifyListeners();
  }

  // Helper methods
  void _setLoading(bool value) {
    _isLoading = value;
    if (value == false) {
      notifyListeners();
    }
  }

  void _clearError() {
    _errorMessage = null;
  }

  void clearError() {
    _clearError();
    notifyListeners();
  }
}
