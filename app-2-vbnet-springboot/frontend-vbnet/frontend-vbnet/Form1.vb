Imports System.IO
Imports System.Text
Imports Newtonsoft.Json

Public Class Form1

    Private selectedId As Integer = 0

    Private Async Sub Form1_Load(sender As Object, e As EventArgs) Handles MyBase.Load
        SetupDataGridView()
        Await LoadJurusan()
        Await LoadMahasiswa()
    End Sub

    Private Sub SetupDataGridView()
        dgvMahasiswa.ReadOnly = True
        dgvMahasiswa.SelectionMode = DataGridViewSelectionMode.FullRowSelect
        dgvMahasiswa.MultiSelect = False
        dgvMahasiswa.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill
        dgvMahasiswa.AllowUserToAddRows = False
    End Sub
    Private Function EscapeCsv(ByVal value As Object) As String
        Dim text As String = ""

        If value IsNot Nothing Then
            text = value.ToString()
        End If

        text = text.Replace("""", """""")

        If text.Contains(",") OrElse text.Contains("""") OrElse text.Contains(vbCr) OrElse text.Contains(vbLf) Then
            text = """" & text & """"
        End If

        Return text
    End Function
    Private Async Function LoadJurusan() As Task
        Try
            Dim data = Await ApiService.GetJurusanAsync()

            cmbJurusan.DataSource = Nothing
            cmbJurusan.DataSource = data
            cmbJurusan.DisplayMember = "DisplayText"
            cmbJurusan.ValueMember = "idJurusan"
            cmbJurusan.SelectedIndex = -1

        Catch ex As Exception
            MessageBox.Show("Gagal memuat data jurusan: " & ex.Message)
        End Try
    End Function

    Private Async Function LoadMahasiswa() As Task
        Try
            Dim data = Await ApiService.GetMahasiswaAsync()

            data = data.OrderBy(Function(m) m.id).ToList()

            dgvMahasiswa.DataSource = Nothing
            dgvMahasiswa.DataSource = data

            AturKolomMahasiswa()

        Catch ex As Exception
            MessageBox.Show("Gagal memuat data mahasiswa: " & ex.Message)
        End Try
    End Function

    Private Sub AturKolomMahasiswa()
        If dgvMahasiswa.Columns.Count = 0 Then
            Return
        End If

        If dgvMahasiswa.Columns.Contains("id") Then
            dgvMahasiswa.Columns("id").HeaderText = "ID"
        End If

        If dgvMahasiswa.Columns.Contains("nama") Then
            dgvMahasiswa.Columns("nama").HeaderText = "Nama"
        End If

        If dgvMahasiswa.Columns.Contains("umur") Then
            dgvMahasiswa.Columns("umur").HeaderText = "Umur"
        End If

        If dgvMahasiswa.Columns.Contains("nim") Then
            dgvMahasiswa.Columns("nim").HeaderText = "NIM"
        End If

        If dgvMahasiswa.Columns.Contains("tglLahir") Then
            dgvMahasiswa.Columns("tglLahir").HeaderText = "Tanggal Lahir"
        End If

        If dgvMahasiswa.Columns.Contains("alamat") Then
            dgvMahasiswa.Columns("alamat").HeaderText = "Alamat"
        End If

        If dgvMahasiswa.Columns.Contains("idJurusan") Then
            dgvMahasiswa.Columns("idJurusan").HeaderText = "ID Jurusan"
            dgvMahasiswa.Columns("idJurusan").Visible = False
        End If

        If dgvMahasiswa.Columns.Contains("namaJurusan") Then
            dgvMahasiswa.Columns("namaJurusan").HeaderText = "Jurusan"
        End If

        If dgvMahasiswa.Columns.Contains("fakultas") Then
            dgvMahasiswa.Columns("fakultas").HeaderText = "Fakultas"
        End If

        If dgvMahasiswa.Columns.Contains("jenjang") Then
            dgvMahasiswa.Columns("jenjang").HeaderText = "Jenjang"
        End If
    End Sub
    Private Sub dgvMahasiswa_CellClick(sender As Object, e As DataGridViewCellEventArgs) Handles dgvMahasiswa.CellClick
        If e.RowIndex < 0 Then
            Return
        End If

        Dim selected = TryCast(dgvMahasiswa.Rows(e.RowIndex).DataBoundItem, Mahasiswa)

        If selected Is Nothing Then
            Return
        End If

        selectedId = selected.id

        txtNama.Text = selected.nama
        txtUmur.Text = selected.umur.ToString()
        txtNim.Text = selected.nim
        txtAlamat.Text = selected.alamat

        If Not String.IsNullOrEmpty(selected.tglLahir) Then
            Dim tanggal As DateTime

            If DateTime.TryParse(selected.tglLahir, tanggal) Then
                dtpTglLahir.Value = tanggal
            End If
        End If

        If selected.idJurusan > 0 Then
            cmbJurusan.SelectedValue = selected.idJurusan
        End If
    End Sub
    Private Sub ResetForm()
        selectedId = 0

        txtNama.Clear()
        txtUmur.Clear()
        txtNim.Clear()
        txtAlamat.Clear()
        txtSearch.Clear()

        dtpTglLahir.Value = DateTime.Now

        If cmbJurusan.Items.Count > 0 Then
            cmbJurusan.SelectedIndex = -1
        End If

        dgvMahasiswa.ClearSelection()
    End Sub
    Private Sub btnReset_Click(sender As Object, e As EventArgs) Handles btnReset.Click
        ResetForm()
    End Sub

    Private Async Sub btnSearch_Click(sender As Object, e As EventArgs) Handles btnSearch.Click
        Try
            Dim keyword = txtSearch.Text.Trim()

            If keyword = "" Then
                Await LoadMahasiswa()
                Return
            End If

            Dim data = Await ApiService.SearchMahasiswaAsync(keyword)

            data = data.OrderBy(Function(m) m.id).ToList()

            dgvMahasiswa.DataSource = Nothing
            dgvMahasiswa.DataSource = data

            AturKolomMahasiswa()

        Catch ex As Exception
            MessageBox.Show("Gagal mencari data: " & ex.Message)
        End Try
    End Sub

    Private Async Sub btnRefresh_Click(sender As Object, e As EventArgs) Handles btnRefresh.Click
        Try
            txtSearch.Clear()
            ResetForm()
            Await LoadMahasiswa()

        Catch ex As Exception
            MessageBox.Show("Gagal refresh data: " & ex.Message)
        End Try
    End Sub

    Private Function ValidateForm() As Boolean
        If txtNama.Text.Trim() = "" Then
            MessageBox.Show("Nama wajib diisi")
            txtNama.Focus()
            Return False
        End If

        If txtUmur.Text.Trim() = "" Then
            MessageBox.Show("Umur wajib diisi")
            txtUmur.Focus()
            Return False
        End If

        If Not IsNumeric(txtUmur.Text.Trim()) Then
            MessageBox.Show("Umur harus berupa angka")
            txtUmur.Focus()
            Return False
        End If

        If CInt(txtUmur.Text.Trim()) <= 0 Then
            MessageBox.Show("Umur harus lebih dari 0")
            txtUmur.Focus()
            Return False
        End If

        If txtNim.Text.Trim() = "" Then
            MessageBox.Show("NIM wajib diisi")
            txtNim.Focus()
            Return False
        End If

        If txtAlamat.Text.Trim() = "" Then
            MessageBox.Show("Alamat wajib diisi")
            txtAlamat.Focus()
            Return False
        End If

        If cmbJurusan.SelectedIndex = -1 OrElse cmbJurusan.SelectedValue Is Nothing Then
            MessageBox.Show("Jurusan wajib dipilih")
            cmbJurusan.Focus()
            Return False
        End If

        Return True
    End Function

    Private Function GetRequestData() As MahasiswaRequest
        Return New MahasiswaRequest With {
            .nama = txtNama.Text.Trim(),
            .umur = CInt(txtUmur.Text.Trim()),
            .nim = txtNim.Text.Trim(),
            .tglLahir = dtpTglLahir.Value.ToString("yyyy-MM-dd"),
            .alamat = txtAlamat.Text.Trim(),
            .idJurusan = CInt(cmbJurusan.SelectedValue)
        }
    End Function

    Private Async Sub btnSave_Click(sender As Object, e As EventArgs) Handles btnSave.Click
        If Not ValidateForm() Then
            Return
        End If

        Try
            Dim request = GetRequestData()

            Await ApiService.CreateMahasiswaAsync(request)

            MessageBox.Show("Data mahasiswa berhasil disimpan")

            ResetForm()
            Await LoadMahasiswa()

        Catch ex As Exception
            MessageBox.Show("Gagal menyimpan data: " & ex.Message)
        End Try
    End Sub

    Private Async Sub btnUpdate_Click(sender As Object, e As EventArgs) Handles btnUpdate.Click
        If selectedId = 0 Then
            MessageBox.Show("Pilih data mahasiswa yang ingin diubah terlebih dahulu")
            Return
        End If

        If Not ValidateForm() Then
            Return
        End If

        Try
            Dim request = GetRequestData()

            Await ApiService.UpdateMahasiswaAsync(selectedId, request)

            MessageBox.Show("Data mahasiswa berhasil diubah")

            ResetForm()
            Await LoadMahasiswa()

        Catch ex As Exception
            MessageBox.Show("Gagal mengubah data: " & ex.Message)
        End Try
    End Sub

    Private Async Sub btnDelete_Click(sender As Object, e As EventArgs) Handles btnDelete.Click
        If selectedId = 0 Then
            MessageBox.Show("Pilih data mahasiswa yang ingin dihapus terlebih dahulu")
            Return
        End If

        Dim confirm = MessageBox.Show(
            "Yakin ingin menghapus data mahasiswa ini?",
            "Konfirmasi Hapus",
            MessageBoxButtons.YesNo,
            MessageBoxIcon.Question
        )

        If confirm = DialogResult.No Then
            Return
        End If

        Try
            Await ApiService.DeleteMahasiswaAsync(selectedId)

            MessageBox.Show("Data mahasiswa berhasil dihapus")

            ResetForm()
            Await LoadMahasiswa()

        Catch ex As Exception
            MessageBox.Show("Gagal menghapus data: " & ex.Message)
        End Try
    End Sub

    Private Sub btnExportCsv_Click(sender As Object, e As EventArgs) Handles btnExportCsv.Click
        Try
            If dgvMahasiswa.Rows.Count = 0 Then
                MessageBox.Show("Tidak ada data untuk diexport")
                Return
            End If

            Dim saveDialog As New SaveFileDialog()
            saveDialog.Filter = "CSV files (*.csv)|*.csv"
            saveDialog.FileName = "data_mahasiswa.csv"

            If saveDialog.ShowDialog() <> DialogResult.OK Then
                Return
            End If

            Dim visibleColumns As New List(Of DataGridViewColumn)

            For Each col As DataGridViewColumn In dgvMahasiswa.Columns
                If col.Visible Then
                    visibleColumns.Add(col)
                End If
            Next

            Using writer As New StreamWriter(saveDialog.FileName, False, New UTF8Encoding(True))
                Dim headers As New List(Of String)

                For Each col As DataGridViewColumn In visibleColumns
                    headers.Add(EscapeCsv(col.HeaderText))
                Next

                writer.WriteLine(String.Join(",", headers))

                For Each row As DataGridViewRow In dgvMahasiswa.Rows
                    If Not row.IsNewRow Then
                        Dim values As New List(Of String)

                        For Each col As DataGridViewColumn In visibleColumns
                            values.Add(EscapeCsv(row.Cells(col.Index).Value))
                        Next

                        writer.WriteLine(String.Join(",", values))
                    End If
                Next
            End Using

            MessageBox.Show("Data berhasil diexport ke CSV", "Sukses")

        Catch ex As Exception
            MessageBox.Show("Gagal export CSV: " & ex.Message)
        End Try
    End Sub

    Private Sub btnExportJson_Click(sender As Object, e As EventArgs) Handles btnExportJson.Click
        Try
            If dgvMahasiswa.Rows.Count = 0 Then
                MessageBox.Show("Tidak ada data untuk diexport")
                Return
            End If

            Dim saveDialog As New SaveFileDialog()
            saveDialog.Filter = "JSON files (*.json)|*.json"
            saveDialog.FileName = "data_mahasiswa.json"

            If saveDialog.ShowDialog() <> DialogResult.OK Then
                Return
            End If

            Dim exportData As New List(Of Dictionary(Of String, Object))

            For Each row As DataGridViewRow In dgvMahasiswa.Rows
                If Not row.IsNewRow Then
                    Dim item As New Dictionary(Of String, Object)

                    For Each col As DataGridViewColumn In dgvMahasiswa.Columns
                        If col.Visible Then
                            Dim value = row.Cells(col.Index).Value

                            If value Is Nothing Then
                                item(col.HeaderText) = ""
                            Else
                                item(col.HeaderText) = value
                            End If
                        End If
                    Next

                    exportData.Add(item)
                End If
            Next

            Dim json As String = JsonConvert.SerializeObject(exportData, Newtonsoft.Json.Formatting.Indented)
            File.WriteAllText(saveDialog.FileName, json, New UTF8Encoding(True))

            MessageBox.Show("Data berhasil diexport ke JSON", "Sukses")

        Catch ex As Exception
            MessageBox.Show("Gagal export JSON: " & ex.Message)
        End Try
    End Sub

End Class