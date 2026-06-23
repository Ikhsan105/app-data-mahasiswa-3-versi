import { useEffect, useState } from "react";
import api from "./services/api";
import "./App.css";

function App() {
  const initialForm = {
    nama: "",
    umur: "",
    nim: "",
    tgl_lahir: "",
    alamat: "",
    id_jurusan: "",
  };

  const [form, setForm] = useState(initialForm);
  const [mahasiswa, setMahasiswa] = useState([]);
  const [jurusan, setJurusan] = useState([]);
  const [selectedId, setSelectedId] = useState(null);
  const [keyword, setKeyword] = useState("");
  const [loading, setLoading] = useState(false);

  const fetchMahasiswa = async () => {
    try {
      setLoading(true);
      const response = await api.get("/mahasiswa");
      setMahasiswa(response.data.data || []);
    } catch (error) {
      console.error(error);
      alert("Gagal mengambil data mahasiswa");
    } finally {
      setLoading(false);
    }
  };

  const fetchJurusan = async () => {
    try {
      const response = await api.get("/jurusan");
      setJurusan(response.data.data || []);
    } catch (error) {
      console.error(error);
      alert("Gagal mengambil data jurusan");
    }
  };

  useEffect(() => {
    fetchMahasiswa();
    fetchJurusan();
  }, []);

  const handleChange = (event) => {
    const { name, value } = event.target;

    setForm({
      ...form,
      [name]: value,
    });
  };
  
  const validateForm = () => {
    if (!form.nama.trim()) {
      alert("Nama wajib diisi");
      return false;
    }

    if (!form.umur || Number(form.umur) <= 0) {
      alert("Umur harus lebih dari 0");
      return false;
    }

    if (!form.nim.trim()) {
      alert("NIM wajib diisi");
      return false;
    }

    if (!form.tgl_lahir) {
      alert("Tanggal lahir wajib diisi");
      return false;
    }

    if (!form.alamat.trim()) {
      alert("Alamat wajib diisi");
      return false;
    }

    if (!form.id_jurusan) {
      alert("Jurusan wajib dipilih");
      return false;
    }

    return true;
  };

  const handleSave = async () => {
    if (!validateForm()) return;


    const confirmSave = window.confirm("Yakin ingin menambahkan data mahasiswa?");

if (!confirmSave) {
  return;
}
    try {
      const payload = {
        nama: form.nama,
        umur: Number(form.umur),
        nim: form.nim,
        tgl_lahir: form.tgl_lahir,
        alamat: form.alamat,
        id_jurusan: Number(form.id_jurusan),
      };

      await api.post("/mahasiswa", payload);

      alert("Data mahasiswa berhasil disimpan");
      resetForm();
      fetchMahasiswa();
    } catch (error) {
      console.error(error);
      alert(error.response?.data?.message || "Gagal menyimpan data mahasiswa");
    }
  };

  const handleUpdate = async () => {
    if (!selectedId) {
      alert("Pilih data mahasiswa terlebih dahulu");
      return;
    }

    if (!validateForm()) return;

    try {
      const payload = {
        nama: form.nama,
        umur: Number(form.umur),
        nim: form.nim,
        tgl_lahir: form.tgl_lahir,
        alamat: form.alamat,
        id_jurusan: Number(form.id_jurusan),
      };

      await api.put(`/mahasiswa/${selectedId}`, payload);

      alert("Data mahasiswa berhasil diubah");
      resetForm();
      fetchMahasiswa();
    } catch (error) {
      console.error(error);
      alert(error.response?.data?.message || "Gagal mengubah data mahasiswa");
    }
  };

  const handleDelete = async () => {
    if (!selectedId) {
      alert("Pilih data mahasiswa terlebih dahulu");
      return;
    }

    const confirmDelete = window.confirm("Yakin ingin menghapus data ini?");

    if (!confirmDelete) return;

    try {
      await api.delete(`/mahasiswa/${selectedId}`);

      alert("Data mahasiswa berhasil dihapus");
      resetForm();
      fetchMahasiswa();
    } catch (error) {
      console.error(error);
      alert(error.response?.data?.message || "Gagal menghapus data mahasiswa");
    }
  };

  const handleSearch = async () => {
    if (!keyword.trim()) {
      fetchMahasiswa();
      return;
    }

    try {
      setLoading(true);
      const response = await api.get(
        `/mahasiswa/search?keyword=${encodeURIComponent(keyword)}`
      );
      setMahasiswa(response.data.data || []);
    } catch (error) {
      console.error(error);
      alert("Gagal mencari data mahasiswa");
    } finally {
      setLoading(false);
    }
  };

  const selectMahasiswa = (item) => {
    setSelectedId(item.id);

    setForm({
      nama: item.nama,
      umur: item.umur,
      nim: item.nim,
      tgl_lahir: item.tgl_lahir,
      alamat: item.alamat,
      id_jurusan: item.id_jurusan,
    });
  };

  const resetForm = () => {
    setForm(initialForm);
    setSelectedId(null);
  };

  const exportJSON = () => {
    const jsonString = JSON.stringify(mahasiswa, null, 2);
    const blob = new Blob([jsonString], { type: "application/json" });
    const url = URL.createObjectURL(blob);

    const link = document.createElement("a");
    link.href = url;
    link.download = "data-mahasiswa.json";
    link.click();

    URL.revokeObjectURL(url);
  };

  const exportCSV = () => {
    const headers = [
      "ID",
      "Nama",
      "Umur",
      "NIM",
      "Tanggal Lahir",
      "Alamat",
      "Jurusan",
      "Fakultas",
      "Jenjang",
    ];

    const rows = mahasiswa.map((item) => [
      item.id,
      item.nama,
      item.umur,
      item.nim,
      item.tgl_lahir,
      item.alamat,
      item.nama_jurusan,
      item.fakultas,
      item.jenjang,
    ]);

    const csvContent = [headers, ...rows]
      .map((row) =>
        row
          .map((value) => `"${String(value ?? "").replaceAll('"', '""')}"`)
          .join(",")
      )
      .join("\n");

    const blob = new Blob([csvContent], {
      type: "text/csv;charset=utf-8;",
    });

    const url = URL.createObjectURL(blob);

    const link = document.createElement("a");
    link.href = url;
    link.download = "data-mahasiswa.csv";
    link.click();

    URL.revokeObjectURL(url);
  };

  return (
    <div className="app">
      <header className="header">
        <div>
          <h1>Technical Test Mahasiswa</h1>
          <p>React Frontend + Go REST API + PostgreSQL</p>
        </div>
      </header>

      <main className="container">
        <section className="card form-card">
          <h2>Form Mahasiswa</h2>

          {selectedId && (
            <p className="selected-info">
              Sedang mengedit data mahasiswa ID: {selectedId}
            </p>
          )}

          <div className="form-group">
            <label>Nama</label>
            <input
              type="text"
              name="nama"
              value={form.nama}
              onChange={handleChange}
              placeholder="Masukkan nama mahasiswa"
            />
          </div>

          <div className="form-row">
            <div className="form-group">
              <label>Umur</label>
              <input
                type="number"
                name="umur"
                value={form.umur}
                onChange={handleChange}
                placeholder="Umur"
              />
            </div>

            <div className="form-group">
              <label>NIM</label>
              <input
                type="text"
                name="nim"
                value={form.nim}
                onChange={handleChange}
                placeholder="NIM"
              />
            </div>
          </div>

          <div className="form-group">
            <label>Tanggal Lahir</label>
            <input
              type="date"
              name="tgl_lahir"
              value={form.tgl_lahir}
              onChange={handleChange}
            />
          </div>

          <div className="form-group">
            <label>Alamat</label>
            <textarea
              name="alamat"
              value={form.alamat}
              onChange={handleChange}
              placeholder="Masukkan alamat"
            ></textarea>
          </div>

          <div className="form-group">
            <label>Jurusan</label>
            <select
              name="id_jurusan"
              value={form.id_jurusan}
              onChange={handleChange}
            >
              <option value="">Pilih jurusan</option>
              {jurusan.map((item) => (
                <option key={item.id_jurusan} value={item.id_jurusan}>
                  {item.nama_jurusan} - {item.jenjang}
                </option>
              ))}
            </select>
          </div>

          <div className="button-group">
            <button className="btn save" onClick={handleSave}>
              Save
            </button>

            <button className="btn update" onClick={handleUpdate}>
              Update
            </button>

            <button className="btn delete" onClick={handleDelete}>
              Delete
            </button>

            <button className="btn reset" onClick={resetForm}>
              Reset
            </button>
          </div>
        </section>

        <section className="card table-card">
          <div className="table-header">
            <div>
              <h2>Data Mahasiswa</h2>
              <p>Klik salah satu baris untuk mengedit atau menghapus data.</p>
            </div>

            <div className="export-group">
              <button className="btn export" onClick={exportJSON}>
                Export JSON
              </button>

              <button className="btn export" onClick={exportCSV}>
                Export CSV
              </button>
            </div>
          </div>

          <div className="search-box">
            <input
              type="text"
              value={keyword}
              onChange={(event) => setKeyword(event.target.value)}
              placeholder="Cari nama atau NIM..."
            />

            <button className="btn search" onClick={handleSearch}>
              Search
            </button>

            <button
              className="btn reset"
              onClick={() => {
                setKeyword("");
                fetchMahasiswa();
              }}
            >
              Refresh
            </button>
          </div>

          {loading ? (
            <p className="loading">Loading data...</p>
          ) : (
            <div className="table-wrapper">
              <table>
                <thead>
                  <tr>
                    <th>No</th>
                    <th>Nama</th>
                    <th>NIM</th>
                    <th>Umur</th>
                    <th>Tanggal Lahir</th>
                    <th>Alamat</th>
                    <th>Jurusan</th>
                    <th>Fakultas</th>
                    <th>Jenjang</th>
                  </tr>
                </thead>

                <tbody>
                  {mahasiswa.length > 0 ? (
                    mahasiswa.map((item, index) => (
                      <tr
                        key={item.id}
                        onClick={() => selectMahasiswa(item)}
                        className={selectedId === item.id ? "selected" : ""}
                      >
                        <td>{index + 1}</td>
                        <td>{item.nama}</td>
                        <td>{item.nim}</td>
                        <td>{item.umur}</td>
                        <td>{item.tgl_lahir}</td>
                        <td>{item.alamat}</td>
                        <td>{item.nama_jurusan}</td>
                        <td>{item.fakultas}</td>
                        <td>{item.jenjang}</td>
                      </tr>
                    ))
                  ) : (
                    <tr>
                      <td colSpan="9" className="empty">
                        Data mahasiswa belum tersedia
                      </td>
                    </tr>
                  )}
                </tbody>
              </table>
            </div>
          )}
        </section>
      </main>
    </div>
  );
}

export default App;