# Sistema de Gestión de Productos - Frontend Flutter

## DESARROLLO DE APLICACIONES MÓVILES
**Integración de API REST**

---

## Objetivo
Desarrollar una aplicación Flutter CRUD que permita gestionar datos desde una API REST remota, implementando una interfaz moderna y funcional.

---

## Descripción General del CRUD

Aplicación móvil desarrollada en **Flutter 3.x** que permite gestionar un catálogo de productos mediante una interfaz intuitiva y moderna. Integra autenticación JWT, operaciones CRUD completas y diseño adaptable con temas claro y oscuro.

### Características Principales:
- **Autenticación completa** con JWT
- **Operaciones CRUD** de productos
- **Temas claro y oscuro** con Material Design 3
- **Validaciones en tiempo real** en formularios
- **Almacenamiento seguro** de credenciales
- **Manejo robusto de errores** y estados de carga
- **Arquitectura limpia** con separación de responsabilidades

---

## Requisitos Técnicos

### Framework y Lenguaje
- **Framework**: Flutter 3.9.2 o superior
- **Lenguaje**: Dart 3.x
- **Paquete HTTP**: http 1.2.0
- **Gestión de estado**: Provider 6.1.1

### Dependencias Principales
```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.2.0                        # Peticiones HTTP
  provider: ^6.1.1                    # Gestión de estado
  google_fonts: ^6.2.1                # Tipografía
  flutter_secure_storage: ^9.0.0     # Almacenamiento seguro
  go_router: ^14.0.0                  # Navegación
  shared_preferences: ^2.2.2          # Preferencias locales
  flutter_form_builder: ^9.1.1       # Formularios avanzados
  intl: ^0.19.0                       # Internacionalización
  shimmer: ^3.0.0                     # Efectos de carga
  lottie: ^3.0.0                      # Animaciones
```

---

## Conexión con API REST

### Configuración
- **URL Base**: `http://10.0.2.2:8080/api` (para emulador Android)
- **URL Local**: `http://localhost:8080/api` (para web/desktop)
- **Timeout**: 30 segundos por petición

### Endpoints Consumidos
- POST `/auth/login` - Autenticación
- POST `/auth/register` - Registro de usuario
- GET `/auth/validate` - Validación de token
- GET `/productos` - Listar productos
- GET `/productos/{id}` - Detalle de producto
- POST `/productos` - Crear producto
- PUT `/productos/{id}` - Actualizar producto
- DELETE `/productos/{id}` - Eliminar producto

---

## Pantallas Implementadas

### 1. SplashScreen
- Animación de inicio con logo
- Verificación automática de sesión
- Redirección inteligente (Login o Home)

### 2. LoginScreen
- Formulario con validaciones
- Opción "Recordarme"
- Cambio de tema claro/oscuro
- Enlace a registro
- Loading indicator durante autenticación

### 3. RegisterScreen
- Formulario de registro completo
- Validación de coincidencia de contraseñas
- Validación de formato de email
- Aceptación de términos y condiciones
- Feedback visual de éxito

### 4. Lista de Productos (Home)
- Listado en tarjetas visuales
- Avatar de usuario con menú
- Cambio de tema desde header
- Pull-to-refresh para actualizar
- Botón flotante para crear producto

### 5. Detalle de Producto
- Información completa del producto
- Imagen, precio, stock, categoría
- Botones de editar y eliminar
- Confirmación antes de eliminar
- Metadata (fecha de creación, usuario creador)

### 6. Formulario Producto
- Modo crear y editar
- Validaciones en tiempo real
- Campos: nombre, descripción, precio, stock, categoría, URL imagen
- Indicadores de campos obligatorios
- Loading durante guardado
- Confirmación visual de éxito

---

## Diseño UI/UX

### Estilo Minimalista Implementado

#### Tema Claro
- **Fondo**: Blanco/Gris claro (#F8FAFC)
- **Primary**: Indigo (#6366F1)
- **Secondary**: Purple (#8B5CF6)
- **Tipografía**: Inter (Google Fonts)
- **Bordes**: Redondeados (12-16px)
- **Sombras**: Sutiles y elegantes

#### Tema Oscuro
- **Fondo**: Navy oscuro (#0F172A)
- **Surface**: Gris azulado (#1E293B)
- **Primary**: Indigo claro (#818CF8)
- **Textos**: Blanco/Gris claro
- **Contraste**: Alto para mejor legibilidad

### Componentes Visuales
- Cards con elevación y bordes redondeados
- Inputs con focus destacado
- Botones con estados claros (normal, pressed, disabled)
- Loading indicators circulares
- Snackbars flotantes para notificaciones
- Animaciones suaves en transiciones

---

## Modelo de Datos

### Producto
```dart
class Producto {
  int? id;
  String nombre;
  String descripcion;
  double precio;
  int stock;
  String categoria;
  String? imagenUrl;
  bool activo;
  DateTime? fechaCreacion;
  DateTime? fechaActualizacion;
  String? usernameCreador;
}
```

### Usuario
```dart
class Usuario {
  int? id;
  String username;
  String email;
  String rol;
  bool activo;
  DateTime? fechaCreacion;
  DateTime? fechaUltimoAcceso;
}
```

---

## Servicios Implementados

### AuthService
- login(username, password)
- register(username, email, password)
- validateToken()
- logout()
- isAuthenticated()
- getCurrentUser()

### ProductoService
- obtenerProductos()
- obtenerProductoPorId(id)
- crearProducto(producto)
- actualizarProducto(id, producto)
- eliminarProducto(id)

### StorageService
- saveToken(token)
- getToken()
- deleteToken()
- saveUser(usuario)
- getUser()
- clearAll()

---

## Gestión de Estado

### Providers Implementados

#### AuthProvider
- Manejo de autenticación
- Estados: authenticated, unauthenticated, loading
- Métodos: login, register, logout, checkAuthStatus

#### ProductoProvider
- Gestión de productos
- Estados: loading, success, error
- Métodos: cargarProductos, agregarProducto, actualizarProducto, eliminarProducto

#### ThemeProvider
- Alternancia de temas
- Persistencia de preferencia
- Estados: light, dark

---

## Validaciones

### Formulario de Login
- Usuario: campo requerido
- Contraseña: campo requerido, mínimo 8 caracteres

### Formulario de Registro
- Usuario: 4-50 caracteres
- Email: formato válido con regex
- Contraseña: mínimo 8 caracteres
- Confirmar contraseña: debe coincidir
- Términos: debe estar aceptado

### Formulario de Producto
- Nombre: 3-100 caracteres
- Descripción: máximo 500 caracteres
- Precio: valor decimal positivo
- Stock: número entero positivo
- Categoría: máximo 50 caracteres
- URL imagen: formato URL (opcional)

---

## Manejo de Errores

### Errores HTTP
- **401 Unauthorized**: Logout automático y redirección a Login
- **404 Not Found**: Mensaje amigable
- **500 Server Error**: Opción de reintentar
- **Timeout**: Sugerencia de verificar conexión
- **Sin conexión**: Mensaje de error de red

### Feedback Visual
- Snackbars para operaciones exitosas (verde)
- Snackbars para errores (rojo)
- Dialogs para confirmaciones críticas
- Loading indicators durante operaciones

---

## Seguridad

### Almacenamiento Seguro
- Tokens JWT en **FlutterSecureStorage** (encriptado)
- Datos de usuario encriptados
- Limpieza automática al cerrar sesión

### Comunicación
- Headers Authorization con Bearer token
- HTTPS recomendado en producción
- Validación de respuestas del servidor

---

## Cómo Ejecutar

### 1. Instalar dependencias
```bash
flutter pub get
```

### 2. Verificar dispositivos
```bash
flutter devices
```

### 3. Ejecutar aplicación
```bash
flutter run -d <device-id>
```

**Nota**: En Windows, activar Modo Desarrollador para soporte de symlinks.

---

## Estructura del Proyecto

```
lib/
├── config/           # Configuración de API
├── models/           # Modelos de datos
├── providers/        # Gestión de estado (Provider)
├── screens/          # Pantallas de la aplicación
├── services/         # Servicios de API y almacenamiento
├── theme/            # Temas claro y oscuro
└── main.dart         # Punto de entrada
```

---

## Flujo de Usuario

1. **SplashScreen** → Verifica sesión
2. **LoginScreen** → Usuario ingresa credenciales
3. **HomeScreen** → Lista de productos con operaciones CRUD
4. **DetalleScreen** → Ver información completa
5. **FormScreen** → Crear o editar producto
6. **Logout** → Cierra sesión y limpia datos

---

## Características Destacadas

### Autenticación
- Inicio de sesión con JWT
- Registro de nuevos usuarios
- Persistencia de sesión
- Detección automática de sesión expirada
- Logout con confirmación

### Operaciones CRUD
- ✅ **Create**: Crear productos nuevos
- ✅ **Read**: Listar y ver detalles
- ✅ **Update**: Editar productos existentes
- ✅ **Delete**: Eliminar con confirmación

### Experiencia de Usuario
- Validaciones en tiempo real
- Mensajes de error claros en español
- Loading states elegantes
- Animaciones suaves
- Responsive design
- Accesibilidad optimizada

---

## Tecnologías Utilizadas

- **Flutter 3.9.2**
- **Dart 3.x**
- **Provider** (State Management)
- **HTTP** (REST Client)
- **FlutterSecureStorage** (Secure Storage)
- **Google Fonts** (Typography)
- **Material Design 3** (UI Framework)

---

## Autor
Proyecto desarrollado para la asignatura de Desarrollo de Aplicaciones Móviles
