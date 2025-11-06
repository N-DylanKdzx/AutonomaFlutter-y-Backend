class Producto {
  final int? id;
  final String nombre;
  final String descripcion;
  final double precio;
  final int stock;
  final String categoria;
  final String? imagenUrl;
  final bool activo;
  final DateTime? fechaCreacion;
  final DateTime? fechaActualizacion;
  final String? usernameCreador;

  Producto({
    this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.stock,
    required this.categoria,
    this.imagenUrl,
    this.activo = true,
    this.fechaCreacion,
    this.fechaActualizacion,
    this.usernameCreador,
  });

  factory Producto.fromJson(Map<String, dynamic> json) {
    return Producto(
      id: json['id'] != null ? int.parse(json['id'].toString()) : null,
      nombre: json['nombre'].toString(),
      descripcion: json['descripcion'].toString(),
      precio: double.parse(json['precio'].toString()),
      stock: int.parse(json['stock'].toString()),
      categoria: json['categoria'].toString(),
      imagenUrl: json['imagenUrl']?.toString(),
      activo:
          json['activo'] == true ||
          json['activo'].toString().toLowerCase() == 'true',
      fechaCreacion: json['fechaCreacion'] != null
          ? DateTime.parse(json['fechaCreacion'].toString())
          : null,
      fechaActualizacion: json['fechaActualizacion'] != null
          ? DateTime.parse(json['fechaActualizacion'].toString())
          : null,
      usernameCreador: json['usernameCreador']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
      'stock': stock,
      'categoria': categoria,
      if (imagenUrl != null) 'imagenUrl': imagenUrl,
      'activo': activo,
    };
  }

  String get precioFormateado {
    return 'S/ ${precio.toStringAsFixed(2)}';
  }
}
