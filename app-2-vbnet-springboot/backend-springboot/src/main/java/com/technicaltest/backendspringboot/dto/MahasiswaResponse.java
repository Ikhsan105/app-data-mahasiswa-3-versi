package com.technicaltest.backendspringboot.dto;

import com.technicaltest.backendspringboot.model.Mahasiswa;

import java.time.LocalDate;

public class MahasiswaResponse {

    private Long id;
    private String nama;
    private Integer umur;
    private String nim;
    private LocalDate tglLahir;
    private String alamat;

    private Long idJurusan;
    private String namaJurusan;
    private String fakultas;
    private String jenjang;

    public MahasiswaResponse(Mahasiswa mahasiswa) {
        this.id = mahasiswa.getId();
        this.nama = mahasiswa.getNama();
        this.umur = mahasiswa.getUmur();
        this.nim = mahasiswa.getNim();
        this.tglLahir = mahasiswa.getTglLahir();
        this.alamat = mahasiswa.getAlamat();

        if (mahasiswa.getJurusan() != null) {
            this.idJurusan = mahasiswa.getJurusan().getIdJurusan();
            this.namaJurusan = mahasiswa.getJurusan().getNamaJurusan();
            this.fakultas = mahasiswa.getJurusan().getFakultas();
            this.jenjang = mahasiswa.getJurusan().getJenjang();
        }
    }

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

    public Long getIdJurusan() {
        return idJurusan;
    }

    public String getNamaJurusan() {
        return namaJurusan;
    }

    public String getFakultas() {
        return fakultas;
    }

    public String getJenjang() {
        return jenjang;
    }
}