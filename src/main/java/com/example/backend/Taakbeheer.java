package com.example.backend;

import jakarta.persistence.*;

@Entity
@Table(name = "taakbeheer")
public class Taakbeheer {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 1000000)
    private String json;
    @Column(nullable = false)
    private String time;

    public void setJson(String json) {
        this.json = json;
    }
    public String getJson() {
        return json;
    }
    public void setTime(String time) {
        this.time = time;
    }

    public String getTime() {
        return time;
    }

    public Long getId() {
        return id;
    }
}
