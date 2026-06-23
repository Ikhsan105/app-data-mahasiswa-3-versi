Attribute VB_Name = "modKoneksi"
Public conn As ADODB.Connection

Public Sub BukaKoneksi()
    Set conn = New ADODB.Connection

    conn.ConnectionString = "DSN=dsn_mahasiswa;UID=postgres;PWD=postgres;"
    conn.Open
End Sub

Public Sub TutupKoneksi()
    If Not conn Is Nothing Then
        If conn.State = adStateOpen Then
            conn.Close
        End If
    End If

    Set conn = Nothing
End Sub
