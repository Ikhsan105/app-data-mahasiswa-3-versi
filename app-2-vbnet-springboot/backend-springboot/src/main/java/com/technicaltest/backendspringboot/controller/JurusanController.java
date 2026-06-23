package com.technicaltest.backendspringboot.controller;

import com.technicaltest.backendspringboot.model.Jurusan;
import com.technicaltest.backendspringboot.repository.JurusanRepository;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/jurusan")
@CrossOrigin(origins = "*")
public class JurusanController {

    private final JurusanRepository jurusanRepository;

    public JurusanController(JurusanRepository jurusanRepository) {
        this.jurusanRepository = jurusanRepository;
    }

    @GetMapping
    public Map<String, Object> getAllJurusan() {
        List<Jurusan> data = jurusanRepository.findAll();

        Map<String, Object> response = new HashMap<>();
        response.put("message", "Data jurusan berhasil diambil");
        response.put("data", data);

        return response;
    }
}