package com.example.backend;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;

@Entity
@Table(name = "users")
@JsonIgnoreProperties(ignoreUnknown = true)
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

   /* @Column(nullable = false, unique = true)
    private String email;*/
    @Column(nullable = false)
    private String password;
    @Column(nullable = false,unique = true)
    private String code;
    // Getters and setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    /*public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }*/

    public void setCode(String code) {
        this.code = code;
    }

    public String getCode() {
        return code;
    }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}
