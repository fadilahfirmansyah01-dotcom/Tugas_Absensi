# Daftar Hadir Dosen Dpk — Universitas Nurul Jadid

Aplikasi web absensi dosen bulanan (**NO**, **NAMA**, **TANGGAL**, dan **KEHADIRAN**) sesuai format **Daftar Hadir Dosen Dpk — Universitas Nurul Jadid Paiton Probolinggo**.

Berjalan 100% di sisi browser (tanpa backend/database), sehingga dapat langsung dijalankan secara lokal maupun dipublikasikan gratis melalui **GitHub Pages**.

## Fitur Utama
- **Multi-Bulan & Multi-Tahun** dengan penandaan otomatis warna kuning untuk hari **Sabtu & Minggu**.
- **Hari Libur Kustom:** klik angka tanggal pada header tabel untuk menandai atau membatalkan hari libur.
- **Input Kehadiran Cepat:** pilih kuas status (`H`, `I`, `S`, `A`, `Kosong`, atau `Siklus`) lalu klik sel tanggal.
- **Tampilan Fleksibel:** Centang (`✓`), Huruf (`H`), atau **Paraf Digital** (bisa menggambar langsung atau upload gambar paraf per dosen).
- **Kelola Dosen:** tambah, edit, urutkan naik/turun, dan hapus daftar dosen.
- **Logo & Pengesahan:** klik logo universitas atau area tanda tangan/stempel untuk meng-upload gambar resmi, dan ubah judul/penandatangan melalui tombol **Pengaturan Dokumen**.
- **Cetak & Export:**
  - **Cetak / Simpan PDF** (layout *A4 Landscape*)
  - **Export Excel (`.xls`)** lengkap dengan rumus otomatis `COUNTIF`
  - **Export CSV**
  - **Backup / Restore JSON**
- **Tersimpan Otomatis** di `localStorage` browser untuk setiap bulan.

## Struktur File
- `index.html` — Aplikasi web utama (siap untuk GitHub Pages)
- `Daftar_Hadir_Dosen_Oktober_2026.xls` — File Excel contoh bulan Oktober 2026
- `run.bat` — Peluncur praktis untuk Windows (menjalankan server lokal jika Python/Node tersedia, atau membuka `index.html` langsung di browser)
- `.github/workflows/deploy-pages.yml` — Workflow otomatis deploy ke GitHub Pages setiap push ke branch `main`
- `.nojekyll` — Menonaktifkan pemrosesan Jekyll di GitHub Pages

## Cara Menjalankan Secara Lokal
1. **Paling mudah:** klik 2x file `run.bat` atau `index.html`.
2. **Dengan server lokal (opsional):**
   - Python: `python -m http.server 8080` lalu buka `http://localhost:8080`
   - Node.js: `npx serve -l 3000 .` lalu buka `http://localhost:3000`

## Cara Menghubungkan ke GitHub & Deploy GitHub Pages
1. Buat repository baru (kosong, tanpa README/.gitignore) di [GitHub](https://github.com/new), misalnya bernama `absensi-dosen-dpk`.
2. Hubungkan folder lokal ini ke repository GitHub Anda melalui terminal:
   ```bash
   git remote add origin https://github.com/<username>/<nama-repo>.git
   git push -u origin main
   ```
3. Aktifkan **GitHub Pages**:
   - Buka repository di GitHub → **Settings** → **Pages**.
   - Pada **Build and deployment** → **Source**, pilih **GitHub Actions**.
   - GitHub akan otomatis menjalankan workflow `Deploy Daftar Hadir Dosen to GitHub Pages`, dan aplikasi bisa diakses online di:
     `https://<username>.github.io/<nama-repo>/`

> **Catatan Data:** Karena data disimpan di `localStorage` browser masing-masing pengguna, gunakan fitur **Backup / Restore JSON** jika ingin memindahkan data absensi ke komputer atau browser lain.
