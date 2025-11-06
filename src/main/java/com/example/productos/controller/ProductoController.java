package com.example.productos.controller;

import com.example.productos.dto.ProductoCreateDTO;
import com.example.productos.dto.ProductoDTO;
import com.example.productos.dto.ProductoUpdateDTO;
import com.example.productos.service.ProductoService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/productos")
@RequiredArgsConstructor
@CrossOrigin(origins = {"http://localhost:*", "http://10.0.2.2:*"})
public class ProductoController {
    
    private final ProductoService productoService;
    
    @GetMapping
    public ResponseEntity<List<ProductoDTO>> obtenerTodos() {
        return ResponseEntity.ok(productoService.obtenerTodos());
    }
    
    @GetMapping("/{id}")
    public ResponseEntity<ProductoDTO> obtenerPorId(@PathVariable Long id) {
        try {
            return ResponseEntity.ok(productoService.obtenerPorId(id));
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    @PostMapping
    public ResponseEntity<ProductoDTO> crear(
            @Valid @RequestBody ProductoCreateDTO dto,
            Authentication authentication) {
        String username = authentication.getName();
        ProductoDTO producto = productoService.guardar(dto, username);
        return ResponseEntity.status(HttpStatus.CREATED).body(producto);
    }
    
    @PutMapping("/{id}")
    public ResponseEntity<ProductoDTO> actualizar(
            @PathVariable Long id,
            @Valid @RequestBody ProductoUpdateDTO dto) {
        try {
            return ResponseEntity.ok(productoService.actualizar(id, dto));
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable Long id) {
        try {
            productoService.eliminar(id);
            return ResponseEntity.noContent().build();
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    @GetMapping("/search")
    public ResponseEntity<List<ProductoDTO>> buscar(@RequestParam String nombre) {
        return ResponseEntity.ok(productoService.buscarPorNombre(nombre));
    }
    
    @GetMapping("/categoria/{categoria}")
    public ResponseEntity<List<ProductoDTO>> porCategoria(@PathVariable String categoria) {
        return ResponseEntity.ok(productoService.filtrarPorCategoria(categoria));
    }
    
    @GetMapping("/mis-productos")
    public ResponseEntity<List<ProductoDTO>> misProductos(Authentication authentication) {
        String username = authentication.getName();
        return ResponseEntity.ok(productoService.obtenerPorUsuario(username));
    }
    
    @GetMapping("/activos")
    public ResponseEntity<List<ProductoDTO>> activos() {
        return ResponseEntity.ok(productoService.obtenerActivos());
    }
}
