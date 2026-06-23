Public Class ApiResponse(Of T)
    Public Property message As String
    Public Property data As T
End Class

Public Class Jurusan
    Public Property idJurusan As Integer
    Public Property namaJurusan As String
    Public Property fakultas As String
    Public Property jenjang As String

    Public ReadOnly Property DisplayText As String
        Get
            Return namaJurusan & " - " & jenjang
        End Get
    End Property
End Class

Public Class Mahasiswa
    Public Property id As Integer
    Public Property nama As String
    Public Property umur As Integer
    Public Property nim As String
    Public Property tglLahir As String
    Public Property alamat As String
    Public Property idJurusan As Integer
    Public Property namaJurusan As String
    Public Property fakultas As String
    Public Property jenjang As String
End Class

Public Class MahasiswaRequest
    Public Property nama As String
    Public Property umur As Integer
    Public Property nim As String
    Public Property tglLahir As String
    Public Property alamat As String
    Public Property idJurusan As Integer
End Class