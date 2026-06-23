CREATE TABLE IF NOT EXISTS jurusan (
    id_jurusan SERIAL PRIMARY KEY,
    nama_jurusan VARCHAR(100) NOT NULL,
    fakultas VARCHAR(100) NOT NULL,
    jenjang VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS mahasiswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    umur INT NOT NULL CHECK (umur > 0),
    nim VARCHAR(30) NOT NULL UNIQUE,
    tgl_lahir DATE NOT NULL,
    alamat TEXT NOT NULL,
    id_jurusan INT NOT NULL,
    CONSTRAINT fk_mahasiswa_jurusan
        FOREIGN KEY (id_jurusan)
        REFERENCES jurusan(id_jurusan)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO jurusan (nama_jurusan, fakultas, jenjang)
SELECT 'Teknik Informatika', 'Fakultas Teknologi Informasi', 'S1'
WHERE NOT EXISTS (SELECT 1 FROM jurusan WHERE nama_jurusan = 'Teknik Informatika');

INSERT INTO jurusan (nama_jurusan, fakultas, jenjang)
SELECT 'Sistem Informasi', 'Fakultas Teknologi Informasi', 'S1'
WHERE NOT EXISTS (SELECT 1 FROM jurusan WHERE nama_jurusan = 'Sistem Informasi');

INSERT INTO jurusan (nama_jurusan, fakultas, jenjang)
SELECT 'Manajemen Informatika', 'Fakultas Vokasi', 'D3'
WHERE NOT EXISTS (SELECT 1 FROM jurusan WHERE nama_jurusan = 'Manajemen Informatika');

INSERT INTO jurusan (nama_jurusan, fakultas, jenjang)
SELECT 'Teknik Komputer', 'Fakultas Teknik', 'S1'
WHERE NOT EXISTS (SELECT 1 FROM jurusan WHERE nama_jurusan = 'Teknik Komputer');

INSERT INTO mahasiswa (nama, umur, nim, tgl_lahir, alamat, id_jurusan)
SELECT 'Ikhsan Nur Purwanto', 21, '20230001', '2003-05-10', 'Solo', 1
WHERE NOT EXISTS (SELECT 1 FROM mahasiswa WHERE nim = '20230001');

INSERT INTO mahasiswa (nama, umur, nim, tgl_lahir, alamat, id_jurusan)
SELECT 'Budi Santoso', 22, '20230002', '2002-08-12', 'Sukoharjo', 2
WHERE NOT EXISTS (SELECT 1 FROM mahasiswa WHERE nim = '20230002');

INSERT INTO mahasiswa (nama, umur, nim, tgl_lahir, alamat, id_jurusan)
SELECT 'Sinta Maharani', 20, '20230003', '2004-01-25', 'Karanganyar', 1
WHERE NOT EXISTS (SELECT 1 FROM mahasiswa WHERE nim = '20230003');