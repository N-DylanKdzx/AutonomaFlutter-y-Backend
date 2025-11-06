import 'usuario.dart';

class AuthResponse {
  final bool success;
  final String message;
  final String? token;
  final Usuario? usuario;

  AuthResponse({
    required this.success,
    required this.message,
    this.token,
    this.usuario,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      success:
          json['success'] == true ||
          json['success'].toString().toLowerCase() == 'true',
      message: json['message']?.toString() ?? '',
      token: json['token']?.toString(),
      usuario: json['usuario'] != null
          ? Usuario.fromJson(json['usuario'] as Map<String, dynamic>)
          : (json['username'] != null
                ? Usuario(
                    username: json['username'].toString(),
                    email: json['email']?.toString() ?? '',
                    rol: json['rol']?.toString() ?? 'USER',
                  )
                : null),
    );
  }
}

class LoginResponse {
  final String token;
  final String username;
  final String email;
  final String rol;
  final String message;

  LoginResponse({
    required this.token,
    required this.username,
    required this.email,
    required this.rol,
    required this.message,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'].toString(),
      username: json['username'].toString(),
      email: json['email'].toString(),
      rol: json['rol']?.toString() ?? 'USER',
      message: json['message']?.toString() ?? 'Login exitoso',
    );
  }

  Usuario toUsuario() {
    return Usuario(username: username, email: email, rol: rol);
  }
}
