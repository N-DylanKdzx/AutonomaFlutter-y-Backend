package com.example.productos.config;

import com.example.productos.model.Producto;
import com.example.productos.model.Usuario;
import com.example.productos.repository.ProductoRepository;
import com.example.productos.repository.UsuarioRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class DataLoader implements CommandLineRunner {
    
    private final ProductoRepository productoRepository;
    private final UsuarioRepository usuarioRepository;
    private final PasswordEncoder passwordEncoder;
    
    @Override
    public void run(String... args) throws Exception {
        // Crear usuarios si no existen
        if (usuarioRepository.count() == 0) {
            Usuario admin = new Usuario();
            admin.setUsername("admin");
            admin.setEmail("admin@productos.com");
            admin.setPassword(passwordEncoder.encode("admin123"));
            admin.setRol("ADMIN");
            admin.setActivo(true);
            usuarioRepository.save(admin);
            
            Usuario user = new Usuario();
            user.setUsername("user");
            user.setEmail("user@productos.com");
            user.setPassword(passwordEncoder.encode("user123"));
            user.setRol("USER");
            user.setActivo(true);
            usuarioRepository.save(user);
            
            System.out.println("✅ Usuarios de ejemplo creados:");
            System.out.println("   - admin / admin123 (ADMIN)");
            System.out.println("   - user / user123 (USER)");
        }
        
        // Crear productos si no existen
        if (productoRepository.count() == 0) {
            Usuario usuario = usuarioRepository.findByUsername("admin")
                    .orElse(usuarioRepository.findAll().get(0));
            
            crearProducto("Laptop HP", "Laptop profesional para trabajo", 2500.00, 10, 
                    "Electrónica", "https://picsum.photos/400/300?random=1", usuario);
            crearProducto("Mouse Logitech", "Mouse inalámbrico ergonómico", 25.50, 50, 
                    "Accesorios", "https://picsum.photos/400/300?random=2", usuario);
            crearProducto("Teclado Mecánico", "Teclado mecánico RGB retroiluminado", 89.99, 30, 
                    "Accesorios", "https://picsum.photos/400/300?random=3", usuario);
            crearProducto("Monitor Samsung", "Monitor 24 pulgadas Full HD", 350.00, 15, 
                    "Electrónica", "https://picsum.photos/400/300?random=4", usuario);
            crearProducto("Webcam HD", "Cámara web 1080p para videoconferencias", 45.00, 20, 
                    "Accesorios", "https://picsum.photos/400/300?random=5", usuario);
            crearProducto("Tablet Android", "Tablet 10 pulgadas con 128GB", 299.99, 8, 
                    "Electrónica", "https://picsum.photos/400/300?random=6", usuario);
            crearProducto("Auriculares Bluetooth", "Auriculares inalámbricos con cancelación de ruido", 79.99, 25, 
                    "Accesorios", "https://picsum.photos/400/300?random=7", usuario);
            crearProducto("Disco Duro Externo", "1TB USB 3.0", 55.00, 40, 
                    "Electrónica", "https://picsum.photos/400/300?random=8", usuario);
            
            System.out.println("✅ 8 productos de ejemplo cargados");
        }
    }
    
    private void crearProducto(String nombre, String descripcion, Double precio, 
                               Integer stock, String categoria, String imagen, Usuario usuario) {
        Producto producto = new Producto();
        producto.setNombre(nombre);
        producto.setDescripcion(descripcion);
        producto.setPrecio(precio);
        producto.setStock(stock);
        producto.setCategoria(categoria);
        producto.setImagenUrl(imagen);
        producto.setActivo(true);
        producto.setUsuarioCreador(usuario);
        productoRepository.save(producto);
    }
}
