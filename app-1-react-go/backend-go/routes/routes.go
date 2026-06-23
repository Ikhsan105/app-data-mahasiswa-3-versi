package routes

import (
	"backend-go/controllers"

	"github.com/gin-gonic/gin"
)

func SetupRoutes(router *gin.Engine) {
	api := router.Group("/api")

	api.GET("/jurusan", controllers.GetJurusan)

	api.GET("/mahasiswa", controllers.GetMahasiswa)
	api.GET("/mahasiswa/search", controllers.SearchMahasiswa)
	api.GET("/mahasiswa/:id", controllers.GetMahasiswaByID)
	api.POST("/mahasiswa", controllers.CreateMahasiswa)
	api.PUT("/mahasiswa/:id", controllers.UpdateMahasiswa)
	api.DELETE("/mahasiswa/:id", controllers.DeleteMahasiswa)
}