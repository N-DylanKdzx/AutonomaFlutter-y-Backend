package com.example.productos.service;

import com.example.productos.dto.ProductoCreateDTO;
import com.example.productos.dto.ProductoDTO;
import com.example.productos.dto.ProductoUpdateDTO;

import java.util.List;

public interface ProductoService {
    List<ProductoDTO> obtenerTodos();
    ProductoDTO obtenerPorId(Long id);
    ProductoDTO guardar(ProductoCreateDTO dto, String username);
    ProductoDTO actualizar(Long id, ProductoUpdateDTO dto);
    void eliminar(Long id);
    List<ProductoDTO> buscarPorNombre(String nombre);
    List<ProductoDTO> filtrarPorCategoria(String categoria);
    List<ProductoDTO> obtenerPorUsuario(String username);
    List<ProductoDTO> obtenerActivos();
}
