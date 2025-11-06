# Sistema de Gestión de Productos - Backend API REST

## DESARROLLO DE APLICACIONES MÓVILES
**Integración de API REST**

---

## Objetivo
Desarrollar una aplicación para gestionar datos desde una API REST remota en Flutter.

---

## Descripción General del CRUD

Sistema backend desarrollado en **Spring Boot 3.2.0** que proporciona una API REST completa para la gestión de productos con autenticación JWT. Implementa operaciones CRUD (Crear, Leer, Actualizar, Eliminar) con seguridad robusta y validaciones.

### Características Principales:
- **Autenticación JWT** con tokens de 24 horas de duración
- **Spring Security** para protección de endpoints
- **Roles de usuario**: ADMIN y USER
- **Validaciones** completas en DTOs
- **Encriptación** de contraseñas con BCrypt
- **Base de datos Oracle** 21c Express Edition
- **Arquitectura en capas** (Controller, Service, Repository)

---

## Requisitos Técnicos

### Framework y Lenguaje
- **Framework**: Spring Boot 3.2.0
- **Lenguaje**: Java 17
- **Gestor de dependencias**: Maven

### Base de Datos
- **Sistema**: Oracle Database 21c Express Edition
- **Driver**: Oracle JDBC (ojdbc8)
- **ORM**: Spring Data JPA con Hibernate

### Dependencias Principales
- spring-boot-starter-web
- spring-boot-starter-security
- spring-boot-starter-data-jpa
- spring-boot-starter-validation
- jjwt (JWT tokens) - versión 0.11.5
- lombok
- oracle jdbc driver

---

## Configuración de Base de Datos

### Credenciales Oracle
```
URL: jdbc:oracle:thin:@localhost:1521:xe
Usuario: C##PRODUCTOS
Contraseña: 123
```

### Tablas Principales
- **USUARIOS**: Gestión de usuarios con roles
- **PRODUCTOS**: Catálogo de productos con relación a usuarios

---

## Endpoints API

### Autenticación (Públicos)
- **POST** `/api/auth/login` - Inicio de sesión
- **POST** `/api/auth/register` - Registro de usuario
- **GET** `/api/auth/validate` - Validar token JWT

### Productos (Protegidos - Requieren JWT)
- **GET** `/api/productos` - Listar todos los productos
- **GET** `/api/productos/{id}` - Obtener producto por ID
- **POST** `/api/productos` - Crear nuevo producto
- **PUT** `/api/productos/{id}` - Actualizar producto
- **DELETE** `/api/productos/{id}` - Eliminar producto
- **GET** `/api/productos/search?nombre={query}` - Buscar por nombre
- **GET** `/api/productos/categoria/{categoria}` - Filtrar por categoría
- **GET** `/api/productos/mis-productos` - Productos del usuario autenticado
- **GET** `/api/productos/activos` - Listar productos activos

---

## Seguridad Implementada

### JWT (JSON Web Tokens)
- Token generado al iniciar sesión
- Expiración: 24 horas
- Secret key configurado en application.properties
- Filtro de autenticación en cada petición

### Encriptación
- Contraseñas encriptadas con **BCryptPasswordEncoder**
- Validación automática en login

### Roles
- **ADMIN**: Acceso completo al sistema
- **USER**: Acceso estándar a funcionalidades

---

## Cómo Ejecutar

### 1. Compilar el proyecto
```bash
.\mvnw clean package -DskipTests
```

### 2. Ejecutar la aplicación
```bash
java -jar target/productos-api-0.0.1-SNAPSHOT.jar
```

### 3. Verificar
La API estará disponible en: `http://localhost:8080`

---

## Usuarios de Prueba

### Administrador
- Usuario: `admin`
- Contraseña: `admin123`
- Email: admin@app.com
- Rol: ADMIN

### Usuario Estándar
- Usuario: `user`
- Contraseña: `user123`
- Email: user@app.com
- Rol: USER

---

## Estructura del Proyecto

```
src/main/java/com/example/productos/
├── config/             # Configuración de seguridad
├── controller/         # Controladores REST
├── dto/               # Data Transfer Objects
├── model/             # Entidades JPA
├── repository/        # Repositorios de datos
├── security/          # Componentes de seguridad JWT
├── service/           # Lógica de negocio
└── data/              # Carga inicial de datos
```

---

## Validaciones Implementadas

### Backend
- Campos requeridos (@NotBlank, @NotNull)
- Validación de formato de email
- Longitudes mínimas y máximas de campos
- Rangos numéricos para precios y stock
- Unicidad de username y email
- Validación de relaciones entre entidades

---

## Tecnologías Utilizadas

- **Java 17**
- **Spring Boot 3.2.0**
- **Spring Security**
- **JWT (jjwt 0.11.5)**
- **Spring Data JPA**
- **Hibernate**
- **Oracle Database 21c**
- **Lombok**
- **Bean Validation**
- **Maven**

---

## Autor
Proyecto desarrollado para la asignatura de Desarrollo de Aplicaciones Móviles
