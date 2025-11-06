package com.example.productos.repository;

import com.example.productos.model.Producto;
import com.example.productos.model.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ProductoRepository extends JpaRepository<Producto, Long> {
    
    List<Producto> findByNombreContainingIgnoreCase(String nombre);
    
    List<Producto> findByCategoria(String categoria);
    
    List<Producto> findByActivoTrue();
    
    List<Producto> findByUsuarioCreador(Usuario usuario);
}
