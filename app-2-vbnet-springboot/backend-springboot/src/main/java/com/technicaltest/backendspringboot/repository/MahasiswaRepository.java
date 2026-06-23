package com.technicaltest.backendspringboot.repository;

import com.technicaltest.backendspringboot.model.Mahasiswa;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface MahasiswaRepository extends JpaRepository<Mahasiswa, Long> {
    List<Mahasiswa> findByNamaContainingIgnoreCaseOrNimContainingIgnoreCase(String nama, String nim);
}