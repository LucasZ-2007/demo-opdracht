package com.example.backend.controller;

import com.example.backend.User;
import com.example.backend.repository.UserRepository;
import com.example.backend.security.JwtSecurity;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

@CrossOrigin(origins = "*")
@RestController
@RequestMapping("/api/v1/auth")
public class AuthenticationController {
    private AuthenticationManager authenticationManager;
    private UserRepository userRepository;
    private PasswordEncoder passwordEncoder;
    private JwtSecurity jwtSecurity;

    @Autowired
    public AuthenticationController(AuthenticationManager authenticationManager,
     UserRepository userRepository
    , PasswordEncoder passwordEncoder
    , JwtSecurity jwtSecurity) {
        this.authenticationManager = authenticationManager;
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
        this.jwtSecurity = jwtSecurity;
    }
    @PostMapping("/signin")
    public String authenticateUser(@RequestBody User user) {
        Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(
                        user.getUsername(),
                        user.getPassword()
                )
        );
        UserDetails userDetails = (UserDetails) authentication.getPrincipal();
        return jwtSecurity.generateToken(userDetails.getUsername());
    }
    @PostMapping("/signup")
    public String signupUser(@RequestBody User user) {
        if(userRepository.findByName(user.getUsername()).isPresent()) {
            return "User already exists";
        }
        final User newUser = new User(
                user.getUsername(),
                passwordEncoder.encode(user.getPassword()),
                "USER"
        );
        userRepository.save(newUser);
        return "User registered successfully";
    }
}
