package controllers

import (
	"context"
	"net/http"

	"backend-go/config"
	"backend-go/models"

	"github.com/gin-gonic/gin"
)

// GetMahasiswa godoc
// @Summary Menampilkan semua data mahasiswa
// @Description Mengambil seluruh data mahasiswa beserta jurusan dari database
// @Tags Mahasiswa
// @Accept json
// @Produce json
// @Success 200 {object} map[string]interface{}
// @Failure 500 {object} map[string]interface{}
// @Router /api/mahasiswa [get]
func GetMahasiswa(c *gin.Context) {
	rows, err := config.DB.Query(context.Background(), `
		SELECT 
			m.id,
			m.nama,
			m.umur,
			m.nim,
			TO_CHAR(m.tgl_lahir, 'YYYY-MM-DD') AS tgl_lahir,
			m.alamat,
			j.id_jurusan,
			j.nama_jurusan,
			j.fakultas,
			j.jenjang
		FROM mahasiswa m
		JOIN jurusan j ON m.id_jurusan = j.id_jurusan
		ORDER BY m.id ASC
	`)

	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"message": "Gagal mengambil data mahasiswa"})
		return
	}

	defer rows.Close()

	var mahasiswaList []models.Mahasiswa

	for rows.Next() {
		var mahasiswa models.Mahasiswa

		err := rows.Scan(
			&mahasiswa.ID,
			&mahasiswa.Nama,
			&mahasiswa.Umur,
			&mahasiswa.NIM,
			&mahasiswa.TglLahir,
			&mahasiswa.Alamat,
			&mahasiswa.IDJurusan,
			&mahasiswa.NamaJurusan,
			&mahasiswa.Fakultas,
			&mahasiswa.Jenjang,
		)

		if err != nil {
			c.JSON(http.StatusInternalServerError, gin.H{"message": "Gagal membaca data mahasiswa"})
			return
		}

		mahasiswaList = append(mahasiswaList, mahasiswa)
	}

	c.JSON(http.StatusOK, gin.H{
		"message": "Data mahasiswa berhasil diambil",
		"data":    mahasiswaList,
	})
}

// GetMahasiswaByID godoc
// @Summary Menampilkan detail mahasiswa
// @Description Mengambil detail mahasiswa berdasarkan ID
// @Tags Mahasiswa
// @Accept json
// @Produce json
// @Param id path int true "ID Mahasiswa"
// @Success 200 {object} map[string]interface{}
// @Failure 404 {object} map[string]interface{}
// @Router /api/mahasiswa/{id} [get]
func GetMahasiswaByID(c *gin.Context) {
	id := c.Param("id")

	var mahasiswa models.Mahasiswa

	err := config.DB.QueryRow(context.Background(), `
		SELECT 
			m.id,
			m.nama,
			m.umur,
			m.nim,
			TO_CHAR(m.tgl_lahir, 'YYYY-MM-DD') AS tgl_lahir,
			m.alamat,
			j.id_jurusan,
			j.nama_jurusan,
			j.fakultas,
			j.jenjang
		FROM mahasiswa m
		JOIN jurusan j ON m.id_jurusan = j.id_jurusan
		WHERE m.id = $1
	`, id).Scan(
		&mahasiswa.ID,
		&mahasiswa.Nama,
		&mahasiswa.Umur,
		&mahasiswa.NIM,
		&mahasiswa.TglLahir,
		&mahasiswa.Alamat,
		&mahasiswa.IDJurusan,
		&mahasiswa.NamaJurusan,
		&mahasiswa.Fakultas,
		&mahasiswa.Jenjang,
	)

	if err != nil {
		c.JSON(http.StatusNotFound, gin.H{"message": "Data mahasiswa tidak ditemukan"})
		return
	}

	c.JSON(http.StatusOK, gin.H{
		"message": "Detail mahasiswa berhasil diambil",
		"data":    mahasiswa,
	})
}

// CreateMahasiswa godoc
// @Summary Menambahkan data mahasiswa
// @Description Menambahkan data mahasiswa baru ke database
// @Tags Mahasiswa
// @Accept json
// @Produce json
// @Param mahasiswa body models.MahasiswaRequest true "Data Mahasiswa"
// @Success 201 {object} map[string]interface{}
// @Failure 400 {object} map[string]interface{}
// @Failure 500 {object} map[string]interface{}
// @Router /api/mahasiswa [post]
func CreateMahasiswa(c *gin.Context) {
	var request models.MahasiswaRequest

	if err := c.ShouldBindJSON(&request); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"message": "Format input tidak valid"})
		return
	}

	if request.Nama == "" || request.NIM == "" || request.TglLahir == "" || request.Alamat == "" || request.Umur <= 0 || request.IDJurusan <= 0 {
		c.JSON(http.StatusBadRequest, gin.H{"message": "Semua field wajib diisi dengan benar"})
		return
	}

	_, err := config.DB.Exec(context.Background(), `
		INSERT INTO mahasiswa (nama, umur, nim, tgl_lahir, alamat, id_jurusan)
		VALUES ($1, $2, $3, $4, $5, $6)
	`, request.Nama, request.Umur, request.NIM, request.TglLahir, request.Alamat, request.IDJurusan)

	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"message": "Gagal menambahkan data mahasiswa", "error": err.Error()})
		return
	}

	c.JSON(http.StatusCreated, gin.H{
		"message": "Data mahasiswa berhasil ditambahkan",
	})
}

// UpdateMahasiswa godoc
// @Summary Mengubah data mahasiswa
// @Description Mengubah data mahasiswa berdasarkan ID
// @Tags Mahasiswa
// @Accept json
// @Produce json
// @Param id path int true "ID Mahasiswa"
// @Param mahasiswa body models.MahasiswaRequest true "Data Mahasiswa"
// @Success 200 {object} map[string]interface{}
// @Failure 400 {object} map[string]interface{}
// @Failure 404 {object} map[string]interface{}
// @Failure 500 {object} map[string]interface{}
// @Router /api/mahasiswa/{id} [put]
func UpdateMahasiswa(c *gin.Context) {
	id := c.Param("id")

	var request models.MahasiswaRequest

	if err := c.ShouldBindJSON(&request); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"message": "Format input tidak valid"})
		return
	}

	if request.Nama == "" || request.NIM == "" || request.TglLahir == "" || request.Alamat == "" || request.Umur <= 0 || request.IDJurusan <= 0 {
		c.JSON(http.StatusBadRequest, gin.H{"message": "Semua field wajib diisi dengan benar"})
		return
	}

	result, err := config.DB.Exec(context.Background(), `
		UPDATE mahasiswa
		SET nama = $1,
			umur = $2,
			nim = $3,
			tgl_lahir = $4,
			alamat = $5,
			id_jurusan = $6
		WHERE id = $7
	`, request.Nama, request.Umur, request.NIM, request.TglLahir, request.Alamat, request.IDJurusan, id)

	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"message": "Gagal mengubah data mahasiswa", "error": err.Error()})
		return
	}

	if result.RowsAffected() == 0 {
		c.JSON(http.StatusNotFound, gin.H{"message": "Data mahasiswa tidak ditemukan"})
		return
	}

	c.JSON(http.StatusOK, gin.H{
		"message": "Data mahasiswa berhasil diubah",
	})
}

// DeleteMahasiswa godoc
// @Summary Menghapus data mahasiswa
// @Description Menghapus data mahasiswa berdasarkan ID
// @Tags Mahasiswa
// @Accept json
// @Produce json
// @Param id path int true "ID Mahasiswa"
// @Success 200 {object} map[string]interface{}
// @Failure 404 {object} map[string]interface{}
// @Failure 500 {object} map[string]interface{}
// @Router /api/mahasiswa/{id} [delete]
func DeleteMahasiswa(c *gin.Context) {
	id := c.Param("id")

	result, err := config.DB.Exec(context.Background(), `
		DELETE FROM mahasiswa
		WHERE id = $1
	`, id)

	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"message": "Gagal menghapus data mahasiswa"})
		return
	}

	if result.RowsAffected() == 0 {
		c.JSON(http.StatusNotFound, gin.H{"message": "Data mahasiswa tidak ditemukan"})
		return
	}

	c.JSON(http.StatusOK, gin.H{
		"message": "Data mahasiswa berhasil dihapus",
	})
}

// SearchMahasiswa godoc
// @Summary Mencari data mahasiswa
// @Description Mencari mahasiswa berdasarkan nama atau NIM
// @Tags Mahasiswa
// @Accept json
// @Produce json
// @Param keyword query string true "Keyword pencarian"
// @Success 200 {object} map[string]interface{}
// @Failure 500 {object} map[string]interface{}
// @Router /api/mahasiswa/search [get]
func SearchMahasiswa(c *gin.Context) {
	keyword := c.Query("keyword")

	rows, err := config.DB.Query(context.Background(), `
		SELECT 
			m.id,
			m.nama,
			m.umur,
			m.nim,
			TO_CHAR(m.tgl_lahir, 'YYYY-MM-DD') AS tgl_lahir,
			m.alamat,
			j.id_jurusan,
			j.nama_jurusan,
			j.fakultas,
			j.jenjang
		FROM mahasiswa m
		JOIN jurusan j ON m.id_jurusan = j.id_jurusan
		WHERE LOWER(m.nama) LIKE LOWER($1)
		   OR LOWER(m.nim) LIKE LOWER($1)
		ORDER BY m.id ASC
	`, "%"+keyword+"%")

	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"message": "Gagal mencari data mahasiswa"})
		return
	}

	defer rows.Close()

	var mahasiswaList []models.Mahasiswa

	for rows.Next() {
		var mahasiswa models.Mahasiswa

		err := rows.Scan(
			&mahasiswa.ID,
			&mahasiswa.Nama,
			&mahasiswa.Umur,
			&mahasiswa.NIM,
			&mahasiswa.TglLahir,
			&mahasiswa.Alamat,
			&mahasiswa.IDJurusan,
			&mahasiswa.NamaJurusan,
			&mahasiswa.Fakultas,
			&mahasiswa.Jenjang,
		)

		if err != nil {
			c.JSON(http.StatusInternalServerError, gin.H{"message": "Gagal membaca data mahasiswa"})
			return
		}

		mahasiswaList = append(mahasiswaList, mahasiswa)
	}

	c.JSON(http.StatusOK, gin.H{
		"message": "Data pencarian berhasil diambil",
		"data":    mahasiswaList,
	})
}
