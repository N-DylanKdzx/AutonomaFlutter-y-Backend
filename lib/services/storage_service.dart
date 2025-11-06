import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import '../models/usuario.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  final _storage = const FlutterSecureStorage();

  // Keys
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';
  static const String _themeKey = 'theme_mode';
  static const String _rememberMeKey = 'remember_me';

  // Token management
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }

  Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  // User management
  Future<void> saveUser(Usuario usuario) async {
    final jsonString = jsonEncode(usuario.toJson());
    await _storage.write(key: _userKey, value: jsonString);
  }

  Future<Usuario?> getUser() async {
    try {
      final jsonString = await _storage.read(key: _userKey);
      if (jsonString == null || jsonString.isEmpty) return null;

      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      return Usuario.fromJson(jsonMap);
    } catch (e) {
      print('Error al obtener usuario: $e');
      return null;
    }
  }

  Future<void> deleteUser() async {
    await _storage.delete(key: _userKey);
  }

  // Theme management
  Future<void> saveThemeMode(String mode) async {
    await _storage.write(key: _themeKey, value: mode);
  }

  Future<String?> getThemeMode() async {
    return await _storage.read(key: _themeKey);
  }

  // Remember me
  Future<void> saveRememberMe(bool remember) async {
    await _storage.write(key: _rememberMeKey, value: remember.toString());
  }

  Future<bool> getRememberMe() async {
    final value = await _storage.read(key: _rememberMeKey);
    return value?.toLowerCase() == 'true';
  }

  // Clear all data
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }

  // Clear only auth data
  Future<void> clearAuthData() async {
    await deleteToken();
    await deleteUser();
  }
}
