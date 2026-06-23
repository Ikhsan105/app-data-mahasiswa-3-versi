Imports System.Net.Http
Imports System.Text
Imports Newtonsoft.Json

Public Module ApiService

    Private ReadOnly client As New HttpClient()
    Private Const BaseUrl As String = "http://localhost:8081/api"

    Public Async Function GetJurusanAsync() As Task(Of List(Of Jurusan))
        Dim response = Await client.GetAsync(BaseUrl & "/jurusan")
        Dim json = Await response.Content.ReadAsStringAsync()

        If Not response.IsSuccessStatusCode Then
            Throw New Exception(json)
        End If

        Dim result = JsonConvert.DeserializeObject(Of ApiResponse(Of List(Of Jurusan)))(json)
        Return result.data
    End Function

    Public Async Function GetMahasiswaAsync() As Task(Of List(Of Mahasiswa))
        Dim response = Await client.GetAsync(BaseUrl & "/mahasiswa")
        Dim json = Await response.Content.ReadAsStringAsync()

        If Not response.IsSuccessStatusCode Then
            Throw New Exception(json)
        End If

        Dim result = JsonConvert.DeserializeObject(Of ApiResponse(Of List(Of Mahasiswa)))(json)
        Return result.data
    End Function

    Public Async Function SearchMahasiswaAsync(keyword As String) As Task(Of List(Of Mahasiswa))
        Dim url = BaseUrl & "/mahasiswa/search?keyword=" & Uri.EscapeDataString(keyword)

        Dim response = Await client.GetAsync(url)
        Dim json = Await response.Content.ReadAsStringAsync()

        If Not response.IsSuccessStatusCode Then
            Throw New Exception(json)
        End If

        Dim result = JsonConvert.DeserializeObject(Of ApiResponse(Of List(Of Mahasiswa)))(json)
        Return result.data
    End Function

    Public Async Function CreateMahasiswaAsync(request As MahasiswaRequest) As Task
        Dim json = JsonConvert.SerializeObject(request)
        Dim content = New StringContent(json, Encoding.UTF8, "application/json")

        Dim response = Await client.PostAsync(BaseUrl & "/mahasiswa", content)
        Dim responseBody = Await response.Content.ReadAsStringAsync()

        If Not response.IsSuccessStatusCode Then
            Throw New Exception(responseBody)
        End If
    End Function

    Public Async Function UpdateMahasiswaAsync(id As Integer, request As MahasiswaRequest) As Task
        Dim json = JsonConvert.SerializeObject(request)
        Dim content = New StringContent(json, Encoding.UTF8, "application/json")

        Dim response = Await client.PutAsync(BaseUrl & "/mahasiswa/" & id, content)
        Dim responseBody = Await response.Content.ReadAsStringAsync()

        If Not response.IsSuccessStatusCode Then
            Throw New Exception(responseBody)
        End If
    End Function

    Public Async Function DeleteMahasiswaAsync(id As Integer) As Task
        Dim response = Await client.DeleteAsync(BaseUrl & "/mahasiswa/" & id)
        Dim responseBody = Await response.Content.ReadAsStringAsync()

        If Not response.IsSuccessStatusCode Then
            Throw New Exception(responseBody)
        End If
    End Function

End Module