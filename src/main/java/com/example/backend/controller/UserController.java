package com.example.backend.controller;

import com.example.backend.User;
import com.example.backend.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Objects;
import java.util.Optional;

@CrossOrigin(origins = "*")
@RestController
@RequestMapping("/api/users")
public class UserController {
    @Autowired
    private UserRepository userRepository;


    @GetMapping("/all")
    public List<User> getAllUsers() {
        return userRepository.findAll();
    }
    @PostMapping("/clear")
    public List<User> getClearUsers() {
        for(User user : userRepository.findAll()) {
            if(!Objects.equals(user.getRoles(), "ADMIN")) {
                userRepository.delete(user);
            }
        }
        return userRepository.findAll();
    }
    @PostMapping("/del")
    public Boolean getClearUser(@RequestBody String name) {
        Optional<User> user = userRepository.findByName(name);
        if(user.isPresent()) {
            userRepository.delete(user.get());
            return true;
        }
        return false;
    }



}
