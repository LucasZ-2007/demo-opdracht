package com.example.backend.controller;

import com.example.backend.Taakbeheer;
import com.example.backend.repository.TaakbeheerRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@CrossOrigin(origins = "*")
@RestController
@RequestMapping("/api/taakbeheer")
public class TaakbeheerController {
    @Autowired
    private TaakbeheerRepository taakbeheerRepository;


    @GetMapping
    public List<Taakbeheer> getAllTaaken() {
        return taakbeheerRepository.findAll();
    }
    @GetMapping("/last")
    public Taakbeheer getLastTaaken() {
        Taakbeheer taakbeheer = null;
        for (Taakbeheer taak : taakbeheerRepository.findAll()){
            if(taakbeheer == null || taakbeheer.getId() < taak.getId()){
                taakbeheer = taak;
            }
        }
        return taakbeheer;
        //return taakbeheerRepository.getReferenceById(taakbeheerRepository.count() -1);
    }
    @PostMapping("/remove")
    public void removeAllButLastTaaken() {
        Taakbeheer taakbeheer = null;
        for (Taakbeheer taak : taakbeheerRepository.findAll()){
            if(taakbeheer == null || taakbeheer.getId() < taak.getId()){
                taakbeheer = taak;
            }
        }
        Taakbeheer taak = new Taakbeheer();
        taak.setJson(taakbeheer.getJson());
        taak.setTime(taakbeheer.getTime());
        taakbeheerRepository.deleteAll();
        assert taakbeheer != null;
        taakbeheerRepository.save(taak);
    }
    @PostMapping
    public Taakbeheer creatTaak(@RequestParam String json, @RequestParam String time) {
        Taakbeheer taak = new Taakbeheer();
        taak.setJson(json);
        taak.setTime(time);
        return taakbeheerRepository.save(taak);
    }

}
