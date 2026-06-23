package com.technicaltest.backendspringboot.model;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "mahasiswa")
public class Mahasiswa {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nama;

    private Integer umur;

    @Column(unique = true)
    private String nim;

    @Column(name = "tgl_lahir")
    private LocalDate tglLahir;

    private String alamat;

    @ManyToOne
    @JoinColumn(name = "id_jurusan")
    private Jurusan jurusan;

    public Long getId() {
        return id;
    }

    public String getNama() {
        return nama;
    }

    public Integer getUmur() {
        return umur;
    }

    public String getNim() {
        return nim;
    }

    public LocalDate getTglLahir() {
        return tglLahir;
    }

    public String getAlamat() {
        return alamat;
    }

    public Jurusan getJurusan() {
        return jurusan;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public void setNama(String nama) {
        this.nama = nama;
    }

    public void setUmur(Integer umur) {
        this.umur = umur;
    }

    public void setNim(String nim) {
        this.nim = nim;
    }

    public void setTglLahir(LocalDate tglLahir) {
        this.tglLahir = tglLahir;
    }

    public void setAlamat(String alamat) {
        this.alamat = alamat;
    }

    public void setJurusan(Jurusan jurusan) {
        this.jurusan = jurusan;
    }
}