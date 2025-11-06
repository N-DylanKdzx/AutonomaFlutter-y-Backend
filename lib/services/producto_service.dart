import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/producto.dart';
import 'storage_service.dart';
import 'exceptions.dart';

class ProductoService {
  final String baseUrl = ApiConfig.baseUrl;
  final _storage = StorageService();

  // Get headers with JWT token
  Future<Map<String, String>> _getHeaders() async {
    final token = await _storage.getToken();
    final headers = {'Content-Type': 'application/json'};

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }

  Future<List<Producto>> obtenerProductos() async {
    try {
      final headers = await _getHeaders();
      final response = await http
          .get(Uri.parse(baseUrl), headers: headers)
          .timeout(Duration(seconds: ApiConfig.timeout));

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        List<Producto> productos = body
            .map((dynamic item) => Producto.fromJson(item))
            .toList();
        return productos;
      } else if (response.statusCode == 401) {
        throw UnauthorizedException(
          'Sesión expirada. Por favor inicia sesión nuevamente.',
        );
      } else {
        throw Exception(
          'Error al cargar productos. Status: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw Exception('No hay conexión a internet. Verifica tu conexión.');
    } on TimeoutException {
      throw Exception('Tiempo de espera agotado. Intenta nuevamente.');
    } catch (e) {
      if (e is UnauthorizedException) rethrow;
      throw Exception('Error al cargar productos: $e');
    }
  }

  Future<Producto> obtenerProductoPorId(int id) async {
    try {
      final headers = await _getHeaders();
      final response = await http
          .get(Uri.parse('$baseUrl/$id'), headers: headers)
          .timeout(Duration(seconds: ApiConfig.timeout));

      if (response.statusCode == 200) {
        return Producto.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 401) {
        throw UnauthorizedException('Sesión expirada');
      } else if (response.statusCode == 404) {
        throw Exception('Producto no encontrado');
      } else {
        throw Exception('Error al cargar el producto');
      }
    } on SocketException {
      throw Exception('No hay conexión a internet');
    } on TimeoutException {
      throw Exception('Tiempo de espera agotado');
    } catch (e) {
      if (e is UnauthorizedException) rethrow;
      throw Exception('Error: $e');
    }
  }

  Future<Producto> crearProducto(Producto producto) async {
    try {
      final headers = await _getHeaders();
      final response = await http
          .post(
            Uri.parse(baseUrl),
            headers: headers,
            body: jsonEncode(producto.toJson()),
          )
          .timeout(Duration(seconds: ApiConfig.timeout));

      if (response.statusCode == 201) {
        return Producto.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 401) {
        throw UnauthorizedException('Sesión expirada');
      } else {
        throw Exception('Error al crear el producto');
      }
    } on SocketException {
      throw Exception('No hay conexión a internet');
    } on TimeoutException {
      throw Exception('Tiempo de espera agotado');
    } catch (e) {
      if (e is UnauthorizedException) rethrow;
      throw Exception('Error: $e');
    }
  }

  Future<Producto> actualizarProducto(int id, Producto producto) async {
    try {
      final headers = await _getHeaders();
      final response = await http
          .put(
            Uri.parse('$baseUrl/$id'),
            headers: headers,
            body: jsonEncode(producto.toJson()),
          )
          .timeout(Duration(seconds: ApiConfig.timeout));

      if (response.statusCode == 200) {
        return Producto.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 401) {
        throw UnauthorizedException('Sesión expirada');
      } else {
        throw Exception('Error al actualizar el producto');
      }
    } on SocketException {
      throw Exception('No hay conexión a internet');
    } on TimeoutException {
      throw Exception('Tiempo de espera agotado');
    } catch (e) {
      if (e is UnauthorizedException) rethrow;
      throw Exception('Error: $e');
    }
  }

  Future<void> eliminarProducto(int id) async {
    try {
      final headers = await _getHeaders();
      final response = await http
          .delete(Uri.parse('$baseUrl/$id'), headers: headers)
          .timeout(Duration(seconds: ApiConfig.timeout));

      if (response.statusCode == 401) {
        throw UnauthorizedException('Sesión expirada');
      } else if (response.statusCode != 204 && response.statusCode != 200) {
        throw Exception('Error al eliminar el producto');
      }
    } on SocketException {
      throw Exception('No hay conexión a internet');
    } on TimeoutException {
      throw Exception('Tiempo de espera agotado');
    } catch (e) {
      if (e is UnauthorizedException) rethrow;
      throw Exception('Error: $e');
    }
  }
}
