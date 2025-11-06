package com.example.productos.service.impl;

import com.example.productos.dto.*;
import com.example.productos.model.Usuario;
import com.example.productos.repository.UsuarioRepository;
import com.example.productos.security.JwtUtil;
import com.example.productos.service.AuthService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;

@Service
@RequiredArgsConstructor
@Slf4j
public class AuthServiceImpl implements AuthService {
    
    private final UsuarioRepository usuarioRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtUtil jwtUtil;
    private final AuthenticationManager authenticationManager;
    
    @Override
    @Transactional
    public LoginResponseDTO login(LoginRequestDTO request) {
        try {
            // Autenticar
            Authentication authentication = authenticationManager.authenticate(
                    new UsernamePasswordAuthenticationToken(
                            request.getUsername(),
                            request.getPassword()
                    )
            );
            
            // Obtener usuario
            Usuario usuario = usuarioRepository.findByUsername(request.getUsername())
                    .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));
            
            // Actualizar último acceso
            usuario.setFechaUltimoAcceso(LocalDateTime.now());
            usuarioRepository.save(usuario);
            
            // Generar token
            String token = jwtUtil.generateToken(usuario.getUsername());
            
            log.info("Login exitoso para usuario: {}", usuario.getUsername());
            
            return LoginResponseDTO.builder()
                    .token(token)
                    .username(usuario.getUsername())
                    .email(usuario.getEmail())
                    .rol(usuario.getRol())
                    .message("Login exitoso")
                    .build();
                    
        } catch (Exception e) {
            log.error("Error en login: {}", e.getMessage());
            throw new RuntimeException("Credenciales inválidas");
        }
    }
    
    @Override
    @Transactional
    public AuthResponseDTO register(RegisterRequestDTO request) {
        try {
            // Validar si el username ya existe
            if (usuarioRepository.existsByUsername(request.getUsername())) {
                return AuthResponseDTO.builder()
                        .success(false)
                        .message("El username ya está en uso")
                        .build();
            }
            
            // Validar si el email ya existe
            if (usuarioRepository.existsByEmail(request.getEmail())) {
                return AuthResponseDTO.builder()
                        .success(false)
                        .message("El email ya está registrado")
                        .build();
            }
            
            // Crear nuevo usuario
            Usuario usuario = new Usuario();
            usuario.setUsername(request.getUsername());
            usuario.setEmail(request.getEmail());
            usuario.setPassword(passwordEncoder.encode(request.getPassword()));
            usuario.setRol(request.getRol() != null ? request.getRol() : "USER");
            usuario.setActivo(true);
            
            usuarioRepository.save(usuario);
            
            log.info("Usuario registrado exitosamente: {}", usuario.getUsername());
            
            return AuthResponseDTO.builder()
                    .success(true)
                    .message("Usuario registrado exitosamente")
                    .build();
                    
        } catch (Exception e) {
            log.error("Error en registro: {}", e.getMessage());
            return AuthResponseDTO.builder()
                    .success(false)
                    .message("Error al registrar usuario: " + e.getMessage())
                    .build();
        }
    }
    
    @Override
    public boolean validateToken(String token) {
        try {
            String username = jwtUtil.extractUsername(token);
            return jwtUtil.validateToken(token, username);
        } catch (Exception e) {
            return false;
        }
    }
}
