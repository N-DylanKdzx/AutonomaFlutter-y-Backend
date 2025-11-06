import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/auth_response.dart';
import '../models/usuario.dart';
import 'storage_service.dart';

class AuthService {
  final _storage = StorageService();
  final String baseUrl =
      '${ApiConfig.baseUrl.replaceAll('/productos', '')}/auth';

  // Login
  Future<LoginResponse> login(String username, String password) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/login'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'username': username, 'password': password}),
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return LoginResponse.fromJson(data);
      } else if (response.statusCode == 401) {
        throw Exception('Usuario o contraseña incorrectos');
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['message'] ?? 'Error en el login');
      }
    } on SocketException {
      throw Exception(
        'No hay conexión a internet. Verifica tu conexión y vuelve a intentar.',
      );
    } on TimeoutException {
      throw Exception(
        'La conexión tardó demasiado. Verifica tu conexión a internet.',
      );
    } catch (e) {
      if (e.toString().contains('Exception:')) {
        rethrow;
      }
      throw Exception('Error inesperado: ${e.toString()}');
    }
  }

  // Register
  Future<AuthResponse> register(
    String username,
    String email,
    String password,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/register'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'username': username,
              'email': email,
              'password': password,
              'rol': 'USER',
            }),
          )
          .timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body);

      if (response.statusCode == 201 || response.statusCode == 200) {
        return AuthResponse(
          success: true,
          message: data['message'] ?? 'Registro exitoso',
        );
      } else if (response.statusCode == 400) {
        throw Exception(data['message'] ?? 'Error en el registro');
      } else {
        throw Exception(data['message'] ?? 'Error en el servidor');
      }
    } on SocketException {
      throw Exception(
        'No hay conexión a internet. Verifica tu conexión y vuelve a intentar.',
      );
    } on TimeoutException {
      throw Exception(
        'La conexión tardó demasiado. Verifica tu conexión a internet.',
      );
    } catch (e) {
      if (e.toString().contains('Exception:')) {
        rethrow;
      }
      throw Exception('Error inesperado: ${e.toString()}');
    }
  }

  // Validate token
  Future<bool> validateToken() async {
    try {
      final token = await _storage.getToken();
      if (token == null) return false;

      final response = await http
          .get(
            Uri.parse('$baseUrl/validate'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['success'] == true;
      }
      return false;
    } catch (e) {
      print('Error validando token: $e');
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    await _storage.clearAuthData();
  }

  // Check if authenticated
  Future<bool> isAuthenticated() async {
    final hasToken = await _storage.hasToken();
    if (!hasToken) return false;
    return await validateToken();
  }

  // Get current user
  Future<Usuario?> getCurrentUser() async {
    return await _storage.getUser();
  }

  // Save auth data
  Future<void> saveAuthData(String token, Usuario usuario) async {
    await _storage.saveToken(token);
    await _storage.saveUser(usuario);
  }
}
