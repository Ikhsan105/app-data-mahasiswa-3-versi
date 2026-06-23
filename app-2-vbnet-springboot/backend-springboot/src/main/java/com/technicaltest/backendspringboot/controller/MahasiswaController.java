package com.technicaltest.backendspringboot.controller;

import com.technicaltest.backendspringboot.dto.MahasiswaRequest;
import com.technicaltest.backendspringboot.dto.MahasiswaResponse;
import com.technicaltest.backendspringboot.model.Jurusan;
import com.technicaltest.backendspringboot.model.Mahasiswa;
import com.technicaltest.backendspringboot.repository.JurusanRepository;
import com.technicaltest.backendspringboot.repository.MahasiswaRepository;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/mahasiswa")
@CrossOrigin(origins = "*")
public class MahasiswaController {

    private final MahasiswaRepository mahasiswaRepository;
    private final JurusanRepository jurusanRepository;

    public MahasiswaController(
            MahasiswaRepository mahasiswaRepository,
            JurusanRepository jurusanRepository
    ) {
        this.mahasiswaRepository = mahasiswaRepository;
        this.jurusanRepository = jurusanRepository;
    }

    @GetMapping
    public Map<String, Object> getAllMahasiswa() {
        List<MahasiswaResponse> data = mahasiswaRepository.findAll()
                .stream()
                .map(MahasiswaResponse::new)
                .toList();

        Map<String, Object> response = new HashMap<>();
        response.put("message", "Data mahasiswa berhasil diambil");
        response.put("data", data);

        return response;
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> getMahasiswaById(@PathVariable Long id) {
        return mahasiswaRepository.findById(id)
                .map(mahasiswa -> {
                    Map<String, Object> response = new HashMap<>();
                    response.put("message", "Detail mahasiswa berhasil diambil");
                    response.put("data", new MahasiswaResponse(mahasiswa));
                    return ResponseEntity.ok(response);
                })
                .orElseGet(() -> {
                    Map<String, Object> error = new HashMap<>();
                    error.put("message", "Data mahasiswa tidak ditemukan");
                    return ResponseEntity.status(404).body(error);
                });
    }

    @GetMapping("/search")
    public Map<String, Object> searchMahasiswa(@RequestParam String keyword) {
        List<MahasiswaResponse> data = mahasiswaRepository
                .findByNamaContainingIgnoreCaseOrNimContainingIgnoreCase(keyword, keyword)
                .stream()
                .map(MahasiswaResponse::new)
                .toList();

        Map<String, Object> response = new HashMap<>();
        response.put("message", "Data pencarian berhasil diambil");
        response.put("data", data);

        return response;
    }

    @PostMapping
    public ResponseEntity<?> createMahasiswa(@RequestBody MahasiswaRequest request) {
        String validationMessage = validateRequest(request);

        if (validationMessage != null) {
            return ResponseEntity.badRequest().body(Map.of("message", validationMessage));
        }

        Jurusan jurusan = jurusanRepository.findById(request.getIdJurusan()).orElse(null);

        if (jurusan == null) {
            return ResponseEntity.badRequest().body(Map.of("message", "Jurusan tidak ditemukan"));
        }

        Mahasiswa mahasiswa = new Mahasiswa();
        mahasiswa.setNama(request.getNama());
        mahasiswa.setUmur(request.getUmur());
        mahasiswa.setNim(request.getNim());
        mahasiswa.setTglLahir(request.getTglLahir());
        mahasiswa.setAlamat(request.getAlamat());
        mahasiswa.setJurusan(jurusan);

        try {
            mahasiswaRepository.save(mahasiswa);
        } catch (DataIntegrityViolationException e) {
            return ResponseEntity.badRequest().body(Map.of("message", "NIM sudah digunakan"));
        }

        return ResponseEntity.ok(Map.of("message", "Data mahasiswa berhasil ditambahkan"));
    }

    @PutMapping("/{id}")
    public ResponseEntity<?> updateMahasiswa(
            @PathVariable Long id,
            @RequestBody MahasiswaRequest request
    ) {
        String validationMessage = validateRequest(request);

        if (validationMessage != null) {
            return ResponseEntity.badRequest().body(Map.of("message", validationMessage));
        }

        Mahasiswa mahasiswa = mahasiswaRepository.findById(id).orElse(null);

        if (mahasiswa == null) {
            return ResponseEntity.status(404).body(Map.of("message", "Data mahasiswa tidak ditemukan"));
        }

        Jurusan jurusan = jurusanRepository.findById(request.getIdJurusan()).orElse(null);

        if (jurusan == null) {
            return ResponseEntity.badRequest().body(Map.of("message", "Jurusan tidak ditemukan"));
        }

        mahasiswa.setNama(request.getNama());
        mahasiswa.setUmur(request.getUmur());
        mahasiswa.setNim(request.getNim());
        mahasiswa.setTglLahir(request.getTglLahir());
        mahasiswa.setAlamat(request.getAlamat());
        mahasiswa.setJurusan(jurusan);

        try {
            mahasiswaRepository.save(mahasiswa);
        } catch (DataIntegrityViolationException e) {
            return ResponseEntity.badRequest().body(Map.of("message", "NIM sudah digunakan"));
        }

        return ResponseEntity.ok(Map.of("message", "Data mahasiswa berhasil diubah"));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteMahasiswa(@PathVariable Long id) {
        if (!mahasiswaRepository.existsById(id)) {
            return ResponseEntity.status(404).body(Map.of("message", "Data mahasiswa tidak ditemukan"));
        }

        mahasiswaRepository.deleteById(id);

        return ResponseEntity.ok(Map.of("message", "Data mahasiswa berhasil dihapus"));
    }

    private String validateRequest(MahasiswaRequest request) {
        if (request.getNama() == null || request.getNama().isBlank()) {
            return "Nama wajib diisi";
        }

        if (request.getUmur() == null || request.getUmur() <= 0) {
            return "Umur harus lebih dari 0";
        }

        if (request.getNim() == null || request.getNim().isBlank()) {
            return "NIM wajib diisi";
        }

        if (request.getTglLahir() == null) {
            return "Tanggal lahir wajib diisi";
        }

        if (request.getAlamat() == null || request.getAlamat().isBlank()) {
            return "Alamat wajib diisi";
        }

        if (request.getIdJurusan() == null || request.getIdJurusan() <= 0) {
            return "Jurusan wajib dipilih";
        }

        return null;
    }
}