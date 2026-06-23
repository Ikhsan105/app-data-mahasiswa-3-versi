package controllers

import (
	"context"
	"net/http"

	"backend-go/config"
	"backend-go/models"

	"github.com/gin-gonic/gin"
)
// GetJurusan godoc
// @Summary Menampilkan semua data jurusan
// @Description Mengambil seluruh data jurusan dari database
// @Tags Jurusan
// @Accept json
// @Produce json
// @Success 200 {object} map[string]interface{}
// @Failure 500 {object} map[string]interface{}
// @Router /api/jurusan [get]
func GetJurusan(c *gin.Context) {
	rows, err := config.DB.Query(context.Background(), `
		SELECT id_jurusan, nama_jurusan, fakultas, jenjang
		FROM jurusan
		ORDER BY id_jurusan ASC
	`)

	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"message": "Gagal mengambil data jurusan"})
		return
	}

	defer rows.Close()

	var jurusanList []models.Jurusan

	for rows.Next() {
		var jurusan models.Jurusan

		err := rows.Scan(
			&jurusan.IDJurusan,
			&jurusan.NamaJurusan,
			&jurusan.Fakultas,
			&jurusan.Jenjang,
		)

		if err != nil {
			c.JSON(http.StatusInternalServerError, gin.H{"message": "Gagal membaca data jurusan"})
			return
		}

		jurusanList = append(jurusanList, jurusan)
	}

	c.JSON(http.StatusOK, gin.H{
		"message": "Data jurusan berhasil diambil",
		"data":    jurusanList,
	})
}