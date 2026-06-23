VERSION 5.00
Object = "{5E9E78A0-531B-11CF-91F6-C2863C385E30}#1.0#0"; "MSFLXGRD.OCX"
Begin VB.Form frmMahasiswa 
   Caption         =   "Aplikasi Data Mahasiswa - VB6 PostgreSQL"
   ClientHeight    =   7410
   ClientLeft      =   120
   ClientTop       =   465
   ClientWidth     =   11760
   LinkTopic       =   "Form1"
   ScaleHeight     =   7410
   ScaleWidth      =   11760
   StartUpPosition =   3  'Windows Default
   Begin VB.CommandButton cmdExportJson 
      Caption         =   "Export JSON"
      Height          =   375
      Left            =   9960
      TabIndex        =   22
      Top             =   960
      Width           =   735
   End
   Begin VB.CommandButton cmdExportCsv 
      Caption         =   "Export CSV"
      Height          =   375
      Left            =   8880
      TabIndex        =   21
      Top             =   960
      Width           =   735
   End
   Begin MSFlexGridLib.MSFlexGrid gridMahasiswa 
      Height          =   3135
      Left            =   5160
      TabIndex        =   19
      Top             =   1560
      Width           =   6495
      _ExtentX        =   11456
      _ExtentY        =   5530
      _Version        =   393216
      Rows            =   1
      Cols            =   8
   End
   Begin VB.CommandButton cmdCari 
      Caption         =   "Cari"
      Height          =   375
      Left            =   7560
      TabIndex        =   18
      Top             =   960
      Width           =   855
   End
   Begin VB.TextBox txtCari 
      Height          =   375
      Left            =   5160
      TabIndex        =   17
      Top             =   960
      Width           =   2295
   End
   Begin VB.CommandButton cmdRefresh 
      Caption         =   "Refresh"
      Height          =   495
      Left            =   4080
      TabIndex        =   16
      Top             =   4920
      Width           =   975
   End
   Begin VB.CommandButton cmdReset 
      Caption         =   "Reset"
      Height          =   495
      Left            =   3000
      TabIndex        =   15
      Top             =   4920
      Width           =   975
   End
   Begin VB.CommandButton cmdHapus 
      Caption         =   "Hapus"
      Height          =   495
      Left            =   2040
      TabIndex        =   14
      Top             =   4920
      Width           =   855
   End
   Begin VB.CommandButton cmdUpdate 
      Caption         =   "Update"
      Height          =   495
      Left            =   1080
      TabIndex        =   13
      Top             =   4920
      Width           =   855
   End
   Begin VB.CommandButton cmdSimpan 
      Caption         =   "Simpan"
      Height          =   495
      Left            =   120
      TabIndex        =   12
      Top             =   4920
      Width           =   855
   End
   Begin VB.ComboBox cmbJurusan 
      Height          =   315
      Left            =   1440
      Style           =   2  'Dropdown List
      TabIndex        =   11
      Top             =   4320
      Width           =   3015
   End
   Begin VB.TextBox txtAlamat 
      Height          =   495
      Left            =   1440
      TabIndex        =   9
      Top             =   3600
      Width           =   1695
   End
   Begin VB.TextBox txtTglLahir 
      Height          =   405
      Left            =   1440
      TabIndex        =   7
      Text            =   "yyyy-mm-dd"
      Top             =   3120
      Width           =   1695
   End
   Begin VB.TextBox txtNim 
      Height          =   405
      Left            =   1440
      TabIndex        =   5
      Top             =   2640
      Width           =   1695
   End
   Begin VB.TextBox txtUmur 
      Height          =   405
      Left            =   1440
      TabIndex        =   3
      Top             =   2160
      Width           =   1695
   End
   Begin VB.TextBox txtNama 
      Height          =   375
      Left            =   1440
      TabIndex        =   1
      Top             =   1680
      Width           =   1695
   End
   Begin VB.Label Label7 
      Caption         =   "APP 3 - VB6 - POSTGRESQL"
      Height          =   495
      Left            =   240
      TabIndex        =   20
      Top             =   240
      Width           =   5055
   End
   Begin VB.Label Label6 
      Caption         =   "Jurusan"
      Height          =   375
      Left            =   0
      TabIndex        =   10
      Top             =   4320
      Width           =   975
   End
   Begin VB.Label Label5 
      Caption         =   "Alamat"
      Height          =   375
      Left            =   0
      TabIndex        =   8
      Top             =   3840
      Width           =   975
   End
   Begin VB.Label Label4 
      Caption         =   "Tanggal Lahir"
      Height          =   375
      Left            =   0
      TabIndex        =   6
      Top             =   3240
      Width           =   1215
   End
   Begin VB.Label Label3 
      Caption         =   "NIM"
      Height          =   255
      Left            =   120
      TabIndex        =   4
      Top             =   2760
      Width           =   975
   End
   Begin VB.Label Label2 
      Caption         =   "Umur"
      Height          =   255
      Left            =   120
      TabIndex        =   2
      Top             =   2280
      Width           =   975
   End
   Begin VB.Label Label1 
      Caption         =   "Nama"
      Height          =   255
      Left            =   120
      TabIndex        =   0
      Top             =   1680
      Width           =   855
   End
End
Attribute VB_Name = "frmMahasiswa"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Dim selectedId As Long

Private Sub cmdCari_Click()
    Dim keyword As String

    keyword = Trim(txtCari.text)

    If keyword = "" Then
        Call LoadMahasiswa
    Else
        Call CariMahasiswa(keyword)
    End If
End Sub
Private Function GetDesktopPath() As String
    Dim wsh As Object
    Set wsh = CreateObject("WScript.Shell")
    GetDesktopPath = wsh.SpecialFolders("Desktop")
End Function

Private Function EscapeCsv(ByVal text As String) As String
    text = Replace(text, """", """""")

    If InStr(text, ",") > 0 Or InStr(text, """") > 0 Or InStr(text, vbCr) > 0 Or InStr(text, vbLf) > 0 Then
        text = """" & text & """"
    End If

    EscapeCsv = text
End Function

Private Function EscapeJson(ByVal text As String) As String
    text = Replace(text, "\", "\\")
    text = Replace(text, Chr(34), "\" & Chr(34))
    text = Replace(text, vbCrLf, "\n")
    text = Replace(text, vbCr, "\n")
    text = Replace(text, vbLf, "\n")
    text = Replace(text, vbTab, "\t")

    EscapeJson = text
End Function

Private Function VisibleGridColCount() As Integer
    Dim c As Integer
    Dim total As Integer

    total = 0

    For c = 0 To gridMahasiswa.Cols - 1
        If gridMahasiswa.ColWidth(c) > 0 Then
            total = total + 1
        End If
    Next c

    VisibleGridColCount = total
End Function

Private Sub cmdExportCsv_Click()
    On Error GoTo ErrorHandler

    If gridMahasiswa.Rows <= 1 Then
        MsgBox "Tidak ada data untuk diexport", vbExclamation, "Export CSV"
        Exit Sub
    End If

    Dim path As String
    Dim fileNo As Integer
    Dim r As Integer
    Dim c As Integer
    Dim line As String

    path = GetDesktopPath() & "\data_mahasiswa_vb6.csv"

    fileNo = FreeFile
    Open path For Output As #fileNo

    line = ""

    For c = 0 To gridMahasiswa.Cols - 1
        If gridMahasiswa.ColWidth(c) > 0 Then
            If line <> "" Then
                line = line & ","
            End If

            line = line & EscapeCsv(gridMahasiswa.TextMatrix(0, c))
        End If
    Next c

    Print #fileNo, line

    For r = 1 To gridMahasiswa.Rows - 1
        line = ""

        For c = 0 To gridMahasiswa.Cols - 1
            If gridMahasiswa.ColWidth(c) > 0 Then
                If line <> "" Then
                    line = line & ","
                End If

                line = line & EscapeCsv(gridMahasiswa.TextMatrix(r, c))
            End If
        Next c

        Print #fileNo, line
    Next r

    Close #fileNo

    MsgBox "Data berhasil diexport ke CSV:" & vbCrLf & path, vbInformation, "Sukses"
    Exit Sub

ErrorHandler:
    On Error Resume Next
    If fileNo <> 0 Then Close #fileNo
    MsgBox "Gagal export CSV: " & Err.Description, vbCritical, "Error"
End Sub

Private Sub cmdExportJson_Click()
    On Error GoTo ErrorHandler

    If gridMahasiswa.Rows <= 1 Then
        MsgBox "Tidak ada data untuk diexport", vbExclamation, "Export JSON"
        Exit Sub
    End If

    Dim path As String
    Dim fileNo As Integer
    Dim r As Integer
    Dim c As Integer
    Dim pairIndex As Integer
    Dim visibleCount As Integer
    Dim comma As String

    path = GetDesktopPath() & "\data_mahasiswa_vb6.json"
    visibleCount = VisibleGridColCount()

    fileNo = FreeFile
    Open path For Output As #fileNo

    Print #fileNo, "["

    For r = 1 To gridMahasiswa.Rows - 1
        Print #fileNo, "  {"

        pairIndex = 0

        For c = 0 To gridMahasiswa.Cols - 1
            If gridMahasiswa.ColWidth(c) > 0 Then
                pairIndex = pairIndex + 1

                If pairIndex < visibleCount Then
                    comma = ","
                Else
                    comma = ""
                End If

                Print #fileNo, "    """ & EscapeJson(gridMahasiswa.TextMatrix(0, c)) & """: """ & EscapeJson(gridMahasiswa.TextMatrix(r, c)) & """" & comma
            End If
        Next c

        If r < gridMahasiswa.Rows - 1 Then
            Print #fileNo, "  },"
        Else
            Print #fileNo, "  }"
        End If
    Next r

    Print #fileNo, "]"

    Close #fileNo

    MsgBox "Data berhasil diexport ke JSON:" & vbCrLf & path, vbInformation, "Sukses"
    Exit Sub

ErrorHandler:
    On Error Resume Next
    If fileNo <> 0 Then Close #fileNo
    MsgBox "Gagal export JSON: " & Err.Description, vbCritical, "Error"
End Sub

Private Sub txtCari_KeyPress(KeyAscii As Integer)
    If KeyAscii = 13 Then
        KeyAscii = 0
        Call cmdCari_Click
    End If
End Sub
Private Sub cmdHapus_Click()
    On Error GoTo ErrorHandler

    If selectedId = 0 Then
        MsgBox "Pilih data mahasiswa yang ingin dihapus terlebih dahulu", vbExclamation, "Validasi"
        Exit Sub
    End If

    Dim konfirmasi As Integer

    konfirmasi = MsgBox("Yakin ingin menghapus data mahasiswa ini?", _
                        vbQuestion + vbYesNo, _
                        "Konfirmasi Hapus")

    If konfirmasi = vbNo Then
        Exit Sub
    End If

    Dim cmd As ADODB.Command
    Dim sql As String

    Call BukaKoneksi

    sql = "DELETE FROM mahasiswa WHERE id = ?"

    Set cmd = New ADODB.Command
    Set cmd.ActiveConnection = conn
    cmd.CommandText = sql
    cmd.CommandType = adCmdText

    cmd.Parameters.Append cmd.CreateParameter("id", adInteger, adParamInput, , selectedId)

    cmd.Execute

    Call TutupKoneksi

    MsgBox "Data mahasiswa berhasil dihapus", vbInformation, "Sukses"

    Call ResetForm
    Call LoadMahasiswa

    Exit Sub

ErrorHandler:
    MsgBox "Gagal menghapus data: " & Err.Description, vbCritical, "Error"
    Call TutupKoneksi
End Sub

Private Sub cmdRefresh_Click()
    Call ResetForm
    Call LoadJurusan
    Call LoadMahasiswa
End Sub

Private Sub cmdReset_Click()
    Call ResetForm
End Sub
Private Sub CariMahasiswa(ByVal keyword As String)
    On Error GoTo ErrorHandler

    Dim cmd As ADODB.Command
    Dim rs As ADODB.Recordset
    Dim sql As String
    Dim rowIndex As Integer
    Dim keywordParam As String

    keywordParam = "%" & keyword & "%"

    Call SetupGrid
    Call BukaKoneksi

    sql = "SELECT m.id, m.nama, m.umur, m.nim, m.tgl_lahir, m.alamat, " & _
          "j.id_jurusan, j.nama_jurusan, j.jenjang " & _
          "FROM mahasiswa m " & _
          "LEFT JOIN jurusan j ON m.id_jurusan = j.id_jurusan " & _
          "WHERE m.nama ILIKE ? OR m.nim ILIKE ? " & _
          "ORDER BY m.id ASC"

    Set cmd = New ADODB.Command
    Set cmd.ActiveConnection = conn
    cmd.CommandText = sql
    cmd.CommandType = adCmdText

    cmd.Parameters.Append cmd.CreateParameter("nama", adVarChar, adParamInput, 100, keywordParam)
    cmd.Parameters.Append cmd.CreateParameter("nim", adVarChar, adParamInput, 50, keywordParam)

    Set rs = cmd.Execute

    Do While Not rs.EOF
        gridMahasiswa.Rows = gridMahasiswa.Rows + 1
        rowIndex = gridMahasiswa.Rows - 1

        gridMahasiswa.TextMatrix(rowIndex, 0) = Nz(rs!id)
        gridMahasiswa.TextMatrix(rowIndex, 1) = Nz(rs!nama)
        gridMahasiswa.TextMatrix(rowIndex, 2) = Nz(rs!umur)
        gridMahasiswa.TextMatrix(rowIndex, 3) = Nz(rs!nim)

        If IsNull(rs!tgl_lahir) Then
            gridMahasiswa.TextMatrix(rowIndex, 4) = ""
        Else
            gridMahasiswa.TextMatrix(rowIndex, 4) = Format(rs!tgl_lahir, "yyyy-mm-dd")
        End If

        gridMahasiswa.TextMatrix(rowIndex, 5) = Nz(rs!alamat)
        gridMahasiswa.TextMatrix(rowIndex, 6) = Nz(rs!id_jurusan)
        gridMahasiswa.TextMatrix(rowIndex, 7) = Nz(rs!nama_jurusan)
        gridMahasiswa.TextMatrix(rowIndex, 8) = Nz(rs!jenjang)

        rs.MoveNext
    Loop

    rs.Close
    Set rs = Nothing
    Set cmd = Nothing

    Call TutupKoneksi
    Exit Sub

ErrorHandler:
    MsgBox "Gagal mencari data: " & Err.Description, vbCritical, "Error"
    Call TutupKoneksi
End Sub
Private Sub cmdSimpan_Click()
    On Error GoTo ErrorHandler

    If ValidasiForm = False Then
        Exit Sub
    End If

    Dim cmd As ADODB.Command
    Dim sql As String
    Dim idJurusan As Long

    idJurusan = cmbJurusan.ItemData(cmbJurusan.ListIndex)

    Call BukaKoneksi

    sql = "INSERT INTO mahasiswa (nama, umur, nim, tgl_lahir, alamat, id_jurusan) " & _
          "VALUES (?, ?, ?, ?, ?, ?)"

    Set cmd = New ADODB.Command
    Set cmd.ActiveConnection = conn
    cmd.CommandText = sql
    cmd.CommandType = adCmdText

    cmd.Parameters.Append cmd.CreateParameter("nama", adVarChar, adParamInput, 100, Trim(txtNama.text))
    cmd.Parameters.Append cmd.CreateParameter("umur", adInteger, adParamInput, , CInt(txtUmur.text))
    cmd.Parameters.Append cmd.CreateParameter("nim", adVarChar, adParamInput, 50, Trim(txtNim.text))
    cmd.Parameters.Append cmd.CreateParameter("tgl_lahir", adDBDate, adParamInput, , CDate(txtTglLahir.text))
    cmd.Parameters.Append cmd.CreateParameter("alamat", adVarChar, adParamInput, 255, Trim(txtAlamat.text))
    cmd.Parameters.Append cmd.CreateParameter("id_jurusan", adInteger, adParamInput, , idJurusan)

    cmd.Execute

    Call TutupKoneksi

    MsgBox "Data mahasiswa berhasil disimpan", vbInformation, "Sukses"

    Call ResetForm
    Call LoadMahasiswa

    Exit Sub

ErrorHandler:
    MsgBox "Gagal menyimpan data: " & Err.Description, vbCritical, "Error"
    Call TutupKoneksi
End Sub

Private Sub cmdTestKoneksi_Click()
    On Error GoTo ErrorHandler

    Call BukaKoneksi

    lblStatus.Caption = "Koneksi PostgreSQL berhasil"
    MsgBox "Koneksi ke PostgreSQL berhasil!", vbInformation, "Sukses"

    Call TutupKoneksi
    Exit Sub

ErrorHandler:
    lblStatus.Caption = "Koneksi gagal"
    MsgBox "Koneksi gagal: " & Err.Description, vbCritical, "Error"
End Sub

Private Function Nz(ByVal value As Variant, Optional ByVal defaultValue As String = "") As String
    If IsNull(value) Then
        Nz = defaultValue
    Else
        Nz = CStr(value)
    End If
End Function

Private Sub SetupGrid()
    With gridMahasiswa
        .Cols = 9
        .Rows = 1

        .TextMatrix(0, 0) = "ID"
        .TextMatrix(0, 1) = "Nama"
        .TextMatrix(0, 2) = "Umur"
        .TextMatrix(0, 3) = "NIM"
        .TextMatrix(0, 4) = "Tanggal Lahir"
        .TextMatrix(0, 5) = "Alamat"
        .TextMatrix(0, 6) = "ID Jurusan"
        .TextMatrix(0, 7) = "Jurusan"
        .TextMatrix(0, 8) = "Jenjang"

        .ColWidth(0) = 700
        .ColWidth(1) = 2000
        .ColWidth(2) = 700
        .ColWidth(3) = 1300
        .ColWidth(4) = 1500
        .ColWidth(5) = 2500
        .ColWidth(6) = 0
        .ColWidth(7) = 2200
        .ColWidth(8) = 900
    End With
End Sub

Private Sub LoadJurusan()
    On Error GoTo ErrorHandler

    Dim rs As ADODB.Recordset
    Dim sql As String
    Dim index As Integer

    cmbJurusan.Clear

    Call BukaKoneksi

    sql = "SELECT id_jurusan, nama_jurusan, jenjang " & _
          "FROM jurusan " & _
          "ORDER BY id_jurusan ASC"

    Set rs = New ADODB.Recordset
    rs.Open sql, conn, adOpenStatic, adLockReadOnly

    Do While Not rs.EOF
        cmbJurusan.AddItem Nz(rs!nama_jurusan) & " - " & Nz(rs!jenjang)
        index = cmbJurusan.NewIndex
        cmbJurusan.ItemData(index) = CLng(rs!id_jurusan)

        rs.MoveNext
    Loop

    rs.Close
    Set rs = Nothing

    Call TutupKoneksi
    Exit Sub

ErrorHandler:
    MsgBox "Gagal memuat data jurusan: " & Err.Description, vbCritical, "Error"
    Call TutupKoneksi
End Sub

Private Sub LoadMahasiswa()
    On Error GoTo ErrorHandler

    Dim rs As ADODB.Recordset
    Dim sql As String
    Dim rowIndex As Integer

    Call SetupGrid
    Call BukaKoneksi

    sql = "SELECT m.id, m.nama, m.umur, m.nim, m.tgl_lahir, m.alamat, " & _
          "j.id_jurusan, j.nama_jurusan, j.jenjang " & _
          "FROM mahasiswa m " & _
          "LEFT JOIN jurusan j ON m.id_jurusan = j.id_jurusan " & _
          "ORDER BY m.id ASC"

    Set rs = New ADODB.Recordset
    rs.Open sql, conn, adOpenStatic, adLockReadOnly

    Do While Not rs.EOF
        gridMahasiswa.Rows = gridMahasiswa.Rows + 1
        rowIndex = gridMahasiswa.Rows - 1

        gridMahasiswa.TextMatrix(rowIndex, 0) = Nz(rs!id)
        gridMahasiswa.TextMatrix(rowIndex, 1) = Nz(rs!nama)
        gridMahasiswa.TextMatrix(rowIndex, 2) = Nz(rs!umur)
        gridMahasiswa.TextMatrix(rowIndex, 3) = Nz(rs!nim)

        If IsNull(rs!tgl_lahir) Then
            gridMahasiswa.TextMatrix(rowIndex, 4) = ""
        Else
            gridMahasiswa.TextMatrix(rowIndex, 4) = Format(rs!tgl_lahir, "yyyy-mm-dd")
        End If

        gridMahasiswa.TextMatrix(rowIndex, 5) = Nz(rs!alamat)
        gridMahasiswa.TextMatrix(rowIndex, 6) = Nz(rs!id_jurusan)
        gridMahasiswa.TextMatrix(rowIndex, 7) = Nz(rs!nama_jurusan)
        gridMahasiswa.TextMatrix(rowIndex, 8) = Nz(rs!jenjang)

        rs.MoveNext
    Loop

    rs.Close
    Set rs = Nothing

    Call TutupKoneksi
    Exit Sub

ErrorHandler:
    MsgBox "Gagal memuat data mahasiswa: " & Err.Description, vbCritical, "Error"
    Call TutupKoneksi
End Sub

Private Sub PilihJurusanById(ByVal idJurusan As Long)
    Dim i As Integer

    For i = 0 To cmbJurusan.ListCount - 1
        If cmbJurusan.ItemData(i) = idJurusan Then
            cmbJurusan.ListIndex = i
            Exit Sub
        End If
    Next i

    cmbJurusan.ListIndex = -1
End Sub
Private Sub Form_Unload(Cancel As Integer)
    On Error Resume Next
    Call TutupKoneksi
End Sub
Private Sub ResetForm()
    selectedId = 0

    txtNama.text = ""
    txtUmur.text = ""
    txtNim.text = ""
    txtTglLahir.text = "yyyy-mm-dd"
    txtAlamat.text = ""
    txtCari.text = ""

    If cmbJurusan.ListCount > 0 Then
        cmbJurusan.ListIndex = -1
    End If

    If gridMahasiswa.Rows > 1 Then
        gridMahasiswa.Row = 1
    End If
End Sub
Private Function ValidasiForm() As Boolean
    If Trim(txtNama.text) = "" Then
        MsgBox "Nama wajib diisi", vbExclamation, "Validasi"
        txtNama.SetFocus
        ValidasiForm = False
        Exit Function
    End If

    If Trim(txtUmur.text) = "" Then
        MsgBox "Umur wajib diisi", vbExclamation, "Validasi"
        txtUmur.SetFocus
        ValidasiForm = False
        Exit Function
    End If

    If Not IsNumeric(txtUmur.text) Then
        MsgBox "Umur harus berupa angka", vbExclamation, "Validasi"
        txtUmur.SetFocus
        ValidasiForm = False
        Exit Function
    End If

    If Val(txtUmur.text) <= 0 Then
        MsgBox "Umur harus lebih dari 0", vbExclamation, "Validasi"
        txtUmur.SetFocus
        ValidasiForm = False
        Exit Function
    End If

    If Trim(txtNim.text) = "" Then
        MsgBox "NIM wajib diisi", vbExclamation, "Validasi"
        txtNim.SetFocus
        ValidasiForm = False
        Exit Function
    End If

    If Trim(txtTglLahir.text) = "" Or Trim(txtTglLahir.text) = "yyyy-mm-dd" Then
        MsgBox "Tanggal lahir wajib diisi dengan format yyyy-mm-dd", vbExclamation, "Validasi"
        txtTglLahir.SetFocus
        ValidasiForm = False
        Exit Function
    End If

    If Not IsDate(txtTglLahir.text) Then
        MsgBox "Format tanggal lahir tidak valid. Gunakan format yyyy-mm-dd", vbExclamation, "Validasi"
        txtTglLahir.SetFocus
        ValidasiForm = False
        Exit Function
    End If

    If Trim(txtAlamat.text) = "" Then
        MsgBox "Alamat wajib diisi", vbExclamation, "Validasi"
        txtAlamat.SetFocus
        ValidasiForm = False
        Exit Function
    End If

    If cmbJurusan.ListIndex = -1 Then
        MsgBox "Jurusan wajib dipilih", vbExclamation, "Validasi"
        cmbJurusan.SetFocus
        ValidasiForm = False
        Exit Function
    End If

    ValidasiForm = True
End Function


Private Sub cmdUpdate_Click()
    On Error GoTo ErrorHandler

    If selectedId = 0 Then
        MsgBox "Pilih data mahasiswa yang ingin diubah terlebih dahulu", vbExclamation, "Validasi"
        Exit Sub
    End If

    If ValidasiForm = False Then
        Exit Sub
    End If

    Dim cmd As ADODB.Command
    Dim sql As String
    Dim idJurusan As Long

    idJurusan = cmbJurusan.ItemData(cmbJurusan.ListIndex)

    Call BukaKoneksi

    sql = "UPDATE mahasiswa SET nama = ?, umur = ?, nim = ?, tgl_lahir = ?, alamat = ?, id_jurusan = ? " & _
          "WHERE id = ?"

    Set cmd = New ADODB.Command
    Set cmd.ActiveConnection = conn
    cmd.CommandText = sql
    cmd.CommandType = adCmdText

    cmd.Parameters.Append cmd.CreateParameter("nama", adVarChar, adParamInput, 100, Trim(txtNama.text))
    cmd.Parameters.Append cmd.CreateParameter("umur", adInteger, adParamInput, , CInt(txtUmur.text))
    cmd.Parameters.Append cmd.CreateParameter("nim", adVarChar, adParamInput, 50, Trim(txtNim.text))
    cmd.Parameters.Append cmd.CreateParameter("tgl_lahir", adDBDate, adParamInput, , CDate(txtTglLahir.text))
    cmd.Parameters.Append cmd.CreateParameter("alamat", adVarChar, adParamInput, 255, Trim(txtAlamat.text))
    cmd.Parameters.Append cmd.CreateParameter("id_jurusan", adInteger, adParamInput, , idJurusan)
    cmd.Parameters.Append cmd.CreateParameter("id", adInteger, adParamInput, , selectedId)

    cmd.Execute

    Call TutupKoneksi

    MsgBox "Data mahasiswa berhasil diubah", vbInformation, "Sukses"

    Call ResetForm
    Call LoadMahasiswa

    Exit Sub

ErrorHandler:
    MsgBox "Gagal mengubah data: " & Err.Description, vbCritical, "Error"
    Call TutupKoneksi
End Sub

Private Sub Form_Load()
    selectedId = 0

    Call SetupGrid
    Call LoadJurusan
    Call LoadMahasiswa
    
End Sub


Private Sub gridMahasiswa_Click()
    On Error GoTo ErrorHandler

    If gridMahasiswa.Row < 1 Then
        Exit Sub
    End If

    selectedId = CLng(gridMahasiswa.TextMatrix(gridMahasiswa.Row, 0))

    txtNama.text = gridMahasiswa.TextMatrix(gridMahasiswa.Row, 1)
    txtUmur.text = gridMahasiswa.TextMatrix(gridMahasiswa.Row, 2)
    txtNim.text = gridMahasiswa.TextMatrix(gridMahasiswa.Row, 3)
    txtTglLahir.text = gridMahasiswa.TextMatrix(gridMahasiswa.Row, 4)
    txtAlamat.text = gridMahasiswa.TextMatrix(gridMahasiswa.Row, 5)

    If gridMahasiswa.TextMatrix(gridMahasiswa.Row, 6) <> "" Then
        Call PilihJurusanById(CLng(gridMahasiswa.TextMatrix(gridMahasiswa.Row, 6)))
    End If

    Exit Sub

ErrorHandler:
    MsgBox "Gagal memilih data: " & Err.Description, vbCritical, "Error"
End Sub
