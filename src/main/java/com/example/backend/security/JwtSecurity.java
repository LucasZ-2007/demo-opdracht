package com.example.backend.security;

import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import io.jsonwebtoken.security.Keys;
import jakarta.annotation.PostConstruct;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;

@Component
public class JwtSecurity {
    private static final Logger log = LoggerFactory.getLogger(JwtSecurity.class);
    @Value("${security.jwt.secret-key}")
    private String secretKey;

    private SecretKey key;

    @PostConstruct
    public void init() {
        this.key = Keys.hmacShaKeyFor(secretKey.getBytes(StandardCharsets.UTF_8));
    }
    public String generateToken(String username) {
        return Jwts.builder().subject(username).signWith(SignatureAlgorithm.HS256, key).compact();
    }
    public String getUsernameFromToken(String token) {
        return Jwts.parser().verifyWith(key).build().parseSignedClaims(token).getPayload().getSubject();
    }
    public Boolean validateToken(String token) {
       try {
           Jwts.parser().verifyWith(key).build().parseSignedClaims(token);
           return true;
       }catch (Exception e) {
           log.error("JWT validation error: {}",e.getMessage());
       }
       return false;
    }
    /*public String extractUsername(String token) {
        return extractClaim(token, Claims::getSubject);
    }

    private <T> T extractClaim(String token, Function<Claims, T> claimsResolver) {
        final Claims claims = extractAllClaims(token);
        return claimsResolver.apply(claims);
    }

    private Claims extractAllClaims(String token) {
        return Jwts.parser().setSigningKey(getSingningKey()).build().parse(token).getBody();
    }

    public String generateToken(UserDetails userDetails) {
        return generateToken(new HashMap<>(),userDetails);
    }
    private String generateToken(Map<String, Object> extraClams, UserDetails userDetails) {
        return Jwts.builder().claims(extraClams).subject(userDetails.getUsername()).issuedAt(new Date(System.currentTimeMillis()))
                .signWith(SignatureAlgorithm.HS256, getSingInKey()).compact();
    }

    public boolean isTokenValid(String token, UserDetails userDetails) {
        return extractUsername(token).equals(userDetails.getUsername());
    }*/
}
