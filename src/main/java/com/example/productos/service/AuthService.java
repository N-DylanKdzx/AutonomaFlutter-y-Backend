package com.example.productos.service;

import com.example.productos.dto.*;

public interface AuthService {
    
    LoginResponseDTO login(LoginRequestDTO request);
    
    AuthResponseDTO register(RegisterRequestDTO request);
    
    boolean validateToken(String token);
}
