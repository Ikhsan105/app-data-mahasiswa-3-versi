package com.technicaltest.backendspringboot.dto;

import java.time.LocalDate;

public class MahasiswaRequest {

    private String nama;
    private Integer umur;
    private String nim;
    private LocalDate tglLahir;
    private String alamat;
    private Long idJurusan;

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

    public Long getIdJurusan() {
        return idJurusan;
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

    public void setIdJurusan(Long idJurusan) {
        this.idJurusan = idJurusan;
    }
}