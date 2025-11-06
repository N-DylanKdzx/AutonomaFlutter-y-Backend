import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/producto_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/auth_provider.dart';
import 'services/producto_service.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/lista_productos_screen.dart';
import 'screens/detalle_producto_screen.dart';
import 'screens/form_producto_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(
          create: (_) => ProductoProvider(ProductoService()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Gestión Productos',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(),
          darkTheme: AppTheme.darkTheme(),
          themeMode: themeProvider.themeMode,
          initialRoute: '/',
          routes: {
            '/': (context) => const SplashScreen(),
            '/login': (context) => const LoginScreen(),
            '/register': (context) => const RegisterScreen(),
            '/home': (context) => const ListaProductosScreen(),
          },
          onGenerateRoute: (settings) {
            if (settings.name == '/detalle') {
              final producto = settings.arguments as dynamic;
              return MaterialPageRoute(
                builder: (context) => DetalleProductoScreen(producto: producto),
              );
            } else if (settings.name == '/form') {
              final producto = settings.arguments as dynamic;
              return MaterialPageRoute(
                builder: (context) => FormProductoScreen(producto: producto),
              );
            }
            return null;
          },
        );
      },
    );
  }
}
