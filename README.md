# Technical Test

## Teknologi
- App 1: React + Go + PostgreSQL
- App 2: VB.NET + Spring Boot + PostgreSQL
- App 3: VB6 + PostgreSQL

## Database
Database: db_mahasiswa
User: postgres
Password: postgres
Port: 5433

## Cara Menjalankan App 1
1. Masuk folder app-1-react-go
2. Jalankan docker compose up -d
3. Jalankan backend Go
4. Jalankan frontend React

## Cara Menjalankan App 2
1. Jalankan Spring Boot di port 8081
2. Buka frontend VB.NET
3. Pastikan API /api/mahasiswa dan /api/jurusan aktif

## Cara Menjalankan App 3
1. Install PostgreSQL ODBC 32-bit
2. Buat DSN dsn_mahasiswa
3. Jalankan aplikasi VB6

## Fitur
- CRUD Mahasiswa
- CRUD/Load Jurusan
- Search
- Validation Input
- Swagger API
- Export CSV
- Export JSON

Nilai tambah yang diterapkan:
- Konsep MVC/layered structure pada backend Go dan Spring Boot
- Validasi input pada frontend dan backend
- Swagger documentation untuk REST API
- Export data CSV dan JSON pada App 2 dan App 3
- Postman testing untuk API App 1 dan App 2
- Database schema dan seed data tersedia
- Tampilan aplikasi dibuat rapi dan user-friendly



app 1 : docker ps 
app 2 : .\mvnw.cmd spring-boot:run 
app 3 : buka exe