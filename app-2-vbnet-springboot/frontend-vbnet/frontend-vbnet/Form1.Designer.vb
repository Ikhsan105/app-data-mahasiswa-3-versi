<Global.Microsoft.VisualBasic.CompilerServices.DesignerGenerated()>
Partial Class Form1
    Inherits System.Windows.Forms.Form

    'Form overrides dispose to clean up the component list.
    <System.Diagnostics.DebuggerNonUserCode()>
    Protected Overrides Sub Dispose(disposing As Boolean)
        Try
            If disposing AndAlso components IsNot Nothing Then
                components.Dispose()
            End If
        Finally
            MyBase.Dispose(disposing)
        End Try
    End Sub

    'Required by the Windows Form Designer
    Private components As System.ComponentModel.IContainer

    'NOTE: The following procedure is required by the Windows Form Designer
    'It can be modified using the Windows Form Designer.
    'Do not modify it using the code editor.
    <System.Diagnostics.DebuggerStepThrough()>
    Private Sub InitializeComponent()
        Label1 = New Label()
        Label2 = New Label()
        txtNama = New TextBox()
        Label3 = New Label()
        txtUmur = New TextBox()
        txtNim = New TextBox()
        Label4 = New Label()
        Label5 = New Label()
        dtpTglLahir = New DateTimePicker()
        Label6 = New Label()
        txtAlamat = New TextBox()
        Label7 = New Label()
        cmbJurusan = New ComboBox()
        btnSave = New Button()
        btnUpdate = New Button()
        btnDelete = New Button()
        btnReset = New Button()
        txtSearch = New TextBox()
        btnSearch = New Button()
        btnRefresh = New Button()
        dgvMahasiswa = New DataGridView()
        btnExportCsv = New Button()
        btnExportJson = New Button()
        CType(dgvMahasiswa, ComponentModel.ISupportInitialize).BeginInit()
        SuspendLayout()
        ' 
        ' Label1
        ' 
        Label1.AutoSize = True
        Label1.Font = New Font("Segoe UI", 15.75F, FontStyle.Bold, GraphicsUnit.Point, CByte(0))
        Label1.Location = New Point(20, 20)
        Label1.Name = "Label1"
        Label1.Size = New Size(409, 30)
        Label1.TabIndex = 0
        Label1.Text = "Data Mahasiswa - VB.NET + Spring Boot"
        ' 
        ' Label2
        ' 
        Label2.AutoSize = True
        Label2.Location = New Point(20, 117)
        Label2.Name = "Label2"
        Label2.Size = New Size(39, 15)
        Label2.TabIndex = 1
        Label2.Text = "Nama"
        ' 
        ' txtNama
        ' 
        txtNama.Location = New Point(84, 114)
        txtNama.Name = "txtNama"
        txtNama.Size = New Size(250, 23)
        txtNama.TabIndex = 2
        ' 
        ' Label3
        ' 
        Label3.AutoSize = True
        Label3.Location = New Point(20, 161)
        Label3.Name = "Label3"
        Label3.Size = New Size(37, 15)
        Label3.TabIndex = 3
        Label3.Text = "Umur"
        ' 
        ' txtUmur
        ' 
        txtUmur.Location = New Point(84, 158)
        txtUmur.Name = "txtUmur"
        txtUmur.Size = New Size(250, 23)
        txtUmur.TabIndex = 4
        ' 
        ' txtNim
        ' 
        txtNim.Location = New Point(84, 205)
        txtNim.Name = "txtNim"
        txtNim.Size = New Size(250, 23)
        txtNim.TabIndex = 5
        ' 
        ' Label4
        ' 
        Label4.AutoSize = True
        Label4.Location = New Point(20, 208)
        Label4.Name = "Label4"
        Label4.Size = New Size(30, 15)
        Label4.TabIndex = 6
        Label4.Text = "NIM"
        ' 
        ' Label5
        ' 
        Label5.AutoSize = True
        Label5.Location = New Point(2, 247)
        Label5.Name = "Label5"
        Label5.Size = New Size(77, 15)
        Label5.TabIndex = 7
        Label5.Text = "Tanggal Lahir"
        ' 
        ' dtpTglLahir
        ' 
        dtpTglLahir.Format = DateTimePickerFormat.Short
        dtpTglLahir.Location = New Point(84, 247)
        dtpTglLahir.Name = "dtpTglLahir"
        dtpTglLahir.Size = New Size(250, 23)
        dtpTglLahir.TabIndex = 8
        ' 
        ' Label6
        ' 
        Label6.AutoSize = True
        Label6.Location = New Point(20, 297)
        Label6.Name = "Label6"
        Label6.Size = New Size(45, 15)
        Label6.TabIndex = 9
        Label6.Text = "Alamat"
        ' 
        ' txtAlamat
        ' 
        txtAlamat.Location = New Point(84, 294)
        txtAlamat.Multiline = True
        txtAlamat.Name = "txtAlamat"
        txtAlamat.Size = New Size(250, 70)
        txtAlamat.TabIndex = 10
        ' 
        ' Label7
        ' 
        Label7.AutoSize = True
        Label7.Location = New Point(24, 393)
        Label7.Name = "Label7"
        Label7.Size = New Size(47, 15)
        Label7.TabIndex = 12
        Label7.Text = "Jurusan"
        ' 
        ' cmbJurusan
        ' 
        cmbJurusan.DropDownStyle = ComboBoxStyle.DropDownList
        cmbJurusan.FormattingEnabled = True
        cmbJurusan.Location = New Point(84, 390)
        cmbJurusan.Name = "cmbJurusan"
        cmbJurusan.Size = New Size(250, 23)
        cmbJurusan.TabIndex = 13
        ' 
        ' btnSave
        ' 
        btnSave.Location = New Point(16, 447)
        btnSave.Name = "btnSave"
        btnSave.Size = New Size(75, 35)
        btnSave.TabIndex = 14
        btnSave.Text = "Save"
        btnSave.UseVisualStyleBackColor = True
        ' 
        ' btnUpdate
        ' 
        btnUpdate.Location = New Point(97, 447)
        btnUpdate.Name = "btnUpdate"
        btnUpdate.Size = New Size(75, 35)
        btnUpdate.TabIndex = 15
        btnUpdate.Text = "Update"
        btnUpdate.UseVisualStyleBackColor = True
        ' 
        ' btnDelete
        ' 
        btnDelete.Location = New Point(178, 447)
        btnDelete.Name = "btnDelete"
        btnDelete.Size = New Size(75, 35)
        btnDelete.TabIndex = 16
        btnDelete.Text = "Delete"
        btnDelete.UseVisualStyleBackColor = True
        ' 
        ' btnReset
        ' 
        btnReset.Location = New Point(259, 447)
        btnReset.Name = "btnReset"
        btnReset.Size = New Size(75, 35)
        btnReset.TabIndex = 17
        btnReset.Text = "Reset"
        btnReset.UseVisualStyleBackColor = True
        ' 
        ' txtSearch
        ' 
        txtSearch.Location = New Point(444, 76)
        txtSearch.Name = "txtSearch"
        txtSearch.Size = New Size(350, 23)
        txtSearch.TabIndex = 18
        ' 
        ' btnSearch
        ' 
        btnSearch.Location = New Point(444, 114)
        btnSearch.Name = "btnSearch"
        btnSearch.Size = New Size(75, 23)
        btnSearch.TabIndex = 19
        btnSearch.Text = "Search"
        btnSearch.UseVisualStyleBackColor = True
        ' 
        ' btnRefresh
        ' 
        btnRefresh.Location = New Point(525, 114)
        btnRefresh.Name = "btnRefresh"
        btnRefresh.Size = New Size(75, 23)
        btnRefresh.TabIndex = 20
        btnRefresh.Text = "Refresh"
        btnRefresh.UseVisualStyleBackColor = True
        ' 
        ' dgvMahasiswa
        ' 
        dgvMahasiswa.AllowUserToAddRows = False
        dgvMahasiswa.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill
        dgvMahasiswa.ColumnHeadersHeightSizeMode = DataGridViewColumnHeadersHeightSizeMode.AutoSize
        dgvMahasiswa.Location = New Point(366, 158)
        dgvMahasiswa.MultiSelect = False
        dgvMahasiswa.Name = "dgvMahasiswa"
        dgvMahasiswa.ReadOnly = True
        dgvMahasiswa.SelectionMode = DataGridViewSelectionMode.FullRowSelect
        dgvMahasiswa.Size = New Size(606, 255)
        dgvMahasiswa.TabIndex = 21
        ' 
        ' btnExportCsv
        ' 
        btnExportCsv.Location = New Point(801, 113)
        btnExportCsv.Name = "btnExportCsv"
        btnExportCsv.Size = New Size(75, 23)
        btnExportCsv.TabIndex = 22
        btnExportCsv.Text = "Export CSV"
        btnExportCsv.UseVisualStyleBackColor = True
        ' 
        ' btnExportJson
        ' 
        btnExportJson.Location = New Point(882, 113)
        btnExportJson.Name = "btnExportJson"
        btnExportJson.Size = New Size(90, 23)
        btnExportJson.TabIndex = 23
        btnExportJson.Text = "Export JSON"
        btnExportJson.UseVisualStyleBackColor = True
        ' 
        ' Form1
        ' 
        AutoScaleDimensions = New SizeF(7F, 15F)
        AutoScaleMode = AutoScaleMode.Font
        ClientSize = New Size(984, 496)
        Controls.Add(btnExportJson)
        Controls.Add(btnExportCsv)
        Controls.Add(dgvMahasiswa)
        Controls.Add(btnRefresh)
        Controls.Add(btnSearch)
        Controls.Add(txtSearch)
        Controls.Add(btnReset)
        Controls.Add(btnDelete)
        Controls.Add(btnUpdate)
        Controls.Add(btnSave)
        Controls.Add(cmbJurusan)
        Controls.Add(Label7)
        Controls.Add(txtAlamat)
        Controls.Add(Label6)
        Controls.Add(dtpTglLahir)
        Controls.Add(Label5)
        Controls.Add(Label4)
        Controls.Add(txtNim)
        Controls.Add(txtUmur)
        Controls.Add(Label3)
        Controls.Add(txtNama)
        Controls.Add(Label2)
        Controls.Add(Label1)
        Name = "Form1"
        StartPosition = FormStartPosition.CenterScreen
        Text = "Aplikasi Data Mahasiswa"
        CType(dgvMahasiswa, ComponentModel.ISupportInitialize).EndInit()
        ResumeLayout(False)
        PerformLayout()
    End Sub

    Friend WithEvents Label1 As Label
    Friend WithEvents Label2 As Label
    Friend WithEvents txtNama As TextBox
    Friend WithEvents Label3 As Label
    Friend WithEvents txtUmur As TextBox
    Friend WithEvents txtNim As TextBox
    Friend WithEvents Label4 As Label
    Friend WithEvents Label5 As Label
    Friend WithEvents dtpTglLahir As DateTimePicker
    Friend WithEvents Label6 As Label
    Friend WithEvents txtAlamat As TextBox
    Friend WithEvents Label7 As Label
    Friend WithEvents cmbJurusan As ComboBox
    Friend WithEvents btnSave As Button
    Friend WithEvents btnUpdate As Button
    Friend WithEvents btnDelete As Button
    Friend WithEvents btnReset As Button
    Friend WithEvents txtSearch As TextBox
    Friend WithEvents btnSearch As Button
    Friend WithEvents btnRefresh As Button
    Friend WithEvents dgvMahasiswa As DataGridView
    Friend WithEvents btnExportCsv As Button
    Friend WithEvents btnExportJson As Button

End Class
