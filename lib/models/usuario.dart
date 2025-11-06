class Usuario {
  final int? id;
  final String username;
  final String email;
  final String rol;
  final bool activo;
  final DateTime? fechaCreacion;
  final DateTime? fechaUltimoAcceso;

  Usuario({
    this.id,
    required this.username,
    required this.email,
    required this.rol,
    this.activo = true,
    this.fechaCreacion,
    this.fechaUltimoAcceso,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'] != null ? int.parse(json['id'].toString()) : null,
      username: json['username'].toString(),
      email: json['email'].toString(),
      rol: json['rol']?.toString() ?? 'USER',
      activo:
          json['activo'] == true ||
          json['activo'].toString().toLowerCase() == 'true',
      fechaCreacion: json['fechaCreacion'] != null
          ? DateTime.parse(json['fechaCreacion'].toString())
          : null,
      fechaUltimoAcceso: json['fechaUltimoAcceso'] != null
          ? DateTime.parse(json['fechaUltimoAcceso'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'username': username,
      'email': email,
      'rol': rol,
      'activo': activo,
      if (fechaCreacion != null)
        'fechaCreacion': fechaCreacion!.toIso8601String(),
      if (fechaUltimoAcceso != null)
        'fechaUltimoAcceso': fechaUltimoAcceso!.toIso8601String(),
    };
  }

  bool get isAdmin => rol.toUpperCase() == 'ADMIN';

  String get rolDisplay {
    return rol.toUpperCase() == 'ADMIN' ? 'Administrador' : 'Usuario';
  }
}
