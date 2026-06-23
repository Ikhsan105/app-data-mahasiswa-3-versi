-- =====================================================
-- SCHEMA DATABASE TECHNICAL TEST
-- Database: db_mahasiswa
-- DBMS    : PostgreSQL
-- =====================================================

-- Optional: hapus tabel lama jika ingin reset database
-- Jalankan bagian DROP ini hanya jika ingin menghapus data lama
-- DROP TABLE IF EXISTS mahasiswa CASCADE;
-- DROP TABLE IF EXISTS jurusan CASCADE;

-- =====================================================
-- TABEL JURUSAN
-- =====================================================
CREATE TABLE IF NOT EXISTS jurusan (
    id_jurusan SERIAL PRIMARY KEY,
    nama_jurusan VARCHAR(100) NOT NULL,
    fakultas VARCHAR(100) NOT NULL,
    jenjang VARCHAR(20) NOT NULL
);

-- =====================================================
-- TABEL MAHASISWA
-- =====================================================
CREATE TABLE IF NOT EXISTS mahasiswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    umur INTEGER NOT NULL,
    nim VARCHAR(50) NOT NULL UNIQUE,
    tgl_lahir DATE NOT NULL,
    alamat VARCHAR(255) NOT NULL,
    id_jurusan INTEGER NOT NULL,

    CONSTRAINT fk_mahasiswa_jurusan
        FOREIGN KEY (id_jurusan)
        REFERENCES jurusan(id_jurusan)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_umur_mahasiswa
        CHECK (umur > 0)
);

-- =====================================================
-- INDEX UNTUK MEMPERCEPAT PENCARIAN
-- =====================================================
CREATE INDEX IF NOT EXISTS idx_mahasiswa_nama
ON mahasiswa(nama);

CREATE INDEX IF NOT EXISTS idx_mahasiswa_nim
ON mahasiswa(nim);

CREATE INDEX IF NOT EXISTS idx_mahasiswa_id_jurusan
ON mahasiswa(id_jurusan);

-- =====================================================
-- SELESAI
-- =====================================================