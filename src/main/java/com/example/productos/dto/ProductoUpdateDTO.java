package com.example.productos.dto;

import jakarta.validation.constraints.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ProductoUpdateDTO {
    
    @NotBlank(message = "El nombre es requerido")
    @Size(min = 3, max = 100)
    private String nombre;
    
    @NotBlank(message = "La descripción es requerida")
    @Size(max = 500)
    private String descripcion;
    
    @NotNull(message = "El precio es requerido")
    @DecimalMin(value = "0.01")
    private Double precio;
    
    @NotNull(message = "El stock es requerido")
    @Min(value = 0)
    private Integer stock;
    
    @NotBlank(message = "La categoría es requerida")
    @Size(max = 50)
    private String categoria;
    
    private String imagenUrl;
    
    private Boolean activo;
}
