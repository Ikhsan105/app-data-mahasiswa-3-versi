package com.technicaltest.backendspringboot.repository;

import com.technicaltest.backendspringboot.model.Jurusan;
import org.springframework.data.jpa.repository.JpaRepository;

public interface JurusanRepository extends JpaRepository<Jurusan, Long> {
}