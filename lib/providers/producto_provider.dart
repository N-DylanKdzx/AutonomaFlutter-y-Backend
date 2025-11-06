import 'package:flutter/foundation.dart';
import '../models/producto.dart';
import '../services/producto_service.dart';

class ProductoProvider extends ChangeNotifier {
  final ProductoService _service;
  List<Producto> _productos = [];
  bool _isLoading = false;
  String? _errorMessage;

  ProductoProvider(this._service);

  List<Producto> get productos => _productos;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> cargarProductos() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _productos = await _service.obtenerProductos();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      _productos = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> agregarProducto(Producto producto) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final nuevoProducto = await _service.crearProducto(producto);
      _productos.add(nuevoProducto);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> actualizarProducto(int id, Producto producto) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final productoActualizado = await _service.actualizarProducto(
        id,
        producto,
      );
      final index = _productos.indexWhere((p) => p.id == id);
      if (index != -1) {
        _productos[index] = productoActualizado;
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> eliminarProducto(int id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _service.eliminarProducto(id);
      _productos.removeWhere((p) => p.id == id);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
