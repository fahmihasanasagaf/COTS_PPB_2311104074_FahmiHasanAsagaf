# Screenshot Aplikasi COTS - Cookbook of The Season

Dokumentasi visual aplikasi COTS dengan screenshot dari setiap halaman utama.

---

## 1. Dashboard (Resep Masakan)

![Dashboard](dashboard.png)

**Deskripsi:**
Halaman utama aplikasi yang menampilkan overview statistik resep dan list resep terbaru.

**Komponen:**
- **Header**: Judul "Resep Masakan" dengan tombol "Daftar Resep"
- **Statistik Resep** (dalam bentuk card):
  - Total Resep: 13
  - Sarapan: 4
  - Makan Siang & Malam: 7
  - Dessert: 2
- **Section Resep Terbaru**: 
  - List 6 resep terbaru
  - Setiap item menampilkan: Icon makanan, nama resep, kategori
  - Contoh: "nasgor goreng reyner (Sarapan)", "Sambel Terasi Abii (Makan Siang)", dst.
- **Floating Action Button**: Tombol (+) untuk menambah resep baru (warna biru)

**Navigasi:**
- Tap "Daftar Resep" → ke halaman Recipe List
- Tap (+) FAB → ke halaman Add Recipe
- Tap salah satu resep → ke halaman Recipe Detail

---

## 2. Daftar Resep (Recipe List)

![Daftar Resep](daftar_resep.png)

**Deskripsi:**
Halaman yang menampilkan semua resep dengan fitur pencarian dan filter berdasarkan kategori.

**Komponen:**
- **Header**: Tombol back dan judul "Daftar Resep" dengan tombol (+) add
- **Search Bar**: Input "Cari resep atau bahan..."
- **Filter Chips** (kategori):
  - Semua (selected/active - biru)
  - Sarapan
  - Makan Siang
  - Makan Malam
  - Dessert (terpotong, dapat di-scroll)
- **Recipe List**:
  - nasgor goreng reyner (Sarapan, 20 Menit)
  - Sambel Terasi Abii (Makan Siang, 20 Menit)
  - Ayam Geprek (Makan Siang, 20 Menit)
  - Rujak Es Krim Fahmi (Dessert, 20 Menit)
  - ayam goreng (Makan Siang, 20 Menit)
  - Dodol Garut (Dessert, 20 Menit)

**Interaksi:**
- Search untuk mencari resep berdasarkan nama/bahan
- Filter chips untuk menyaring kategori
- Tap resep → ke halaman Detail Resep

---

## 3. Tambah Resep (Add Recipe)

![Tambah Resep](tambah_resep.png)

**Deskripsi:**
Form untuk menambahkan resep baru ke aplikasi.

**Komponen:**
- **Header**: Tombol back dan judul "Tambah Resep"
- **Input Fields**:
  1. **Judul Resep**: Text input dengan placeholder "Judul Resep"
  2. **Kategori**: Dropdown dengan pilihan
     - Current selected: "Makan Malam"
     - Options: Sarapan, Makan Siang, Makan Malam, Dessert
  3. **Bahan-bahan**: Multiline text area
     - Placeholder: "Masukkan bahan, pisahkan dengan koma atau enter"
     - Helper text: "Contoh: Nasi Putih (2 piring), Telur (2 butir), Bawang Merah (3 siung)"
  4. **Langkah-langkah**: Multiline text area
     - Placeholder: "Masukkan langkah, pisahkan dengan enter"
     - Helper text: "Contoh: Panaskan minyak, Tumis bumbu halus, dst."

**Validasi:**
- Judul resep wajib diisi
- Kategori wajib dipilih
- Bahan-bahan wajib diisi
- Langkah-langkah wajib diisi

---

## 4. Detail Resep (Recipe Detail)

![Detail Resep](detail_resep.png)

**Deskripsi:**
Halaman yang menampilkan informasi lengkap tentang satu resep.

**Komponen:**
- **Header**: 
  - Tombol back
  - Judul "Detail Resep"
  - Tombol "Edit" (warna biru)
- **Judul Resep**: "Rujak Es Krim Fahmi"
- **Kategori Badge**: "Kategori: Dessert" (label biru)
- **Section Bahan-bahan**:
  - Heading "Bahan-bahan"
  - Bullet points list:
    - 1 buah pir
    - 1 buah apel
    - 10 buah anggur merah
    - 2 buah cabai rawit merah
    - 2 buah cabai merah keriting
    - 100 ml air matang
    - 3 sdm gula pasir
    - 1 sdm cuka
    - Secukupnya es krim
- **Section Langkah-langkah**:
  - Heading "Langkah-langkah"
  - Numbered list (dengan nomor dalam lingkaran biru):
    1. Rebus cabai lalu blender dengan sedikit air hingga halus.
    2. Sajikan segeraan cabai, gula pasir, cuka, dan air matang, aduk rata.
    3. Masukkan pir, apel, dan anggur, aduk rata.
    4. Sajikan rujak buah ke mangkok. Tambahkan es krim vanila di atasnya. Sajikan segera.
- **Section Catatan**:
  - Heading "Catatan"
  - Text: "Semoga Enak Ibu Ibu, Selamat Dicoba"

**Interaksi:**
- Tap tombol back → kembali ke Recipe List
- Tap tombol "Edit" → ke halaman Edit Recipe
- Scroll untuk melihat informasi lengkap

---

## Panduan Penempatan Screenshot

Untuk menampilkan screenshot di dokumentasi, gunakan struktur folder berikut:

```
docs/
├── screenshots/
│   ├── dashboard.png         # Dashboard screenshot
│   ├── daftar_resep.png     # Recipe List screenshot
│   ├── tambah_resep.png     # Add Recipe screenshot
│   ├── detail_resep.png     # Recipe Detail screenshot
│   └── README.md            # File dokumentasi ini
└── DOKUMENTASI.md           # Dokumentasi lengkap
```

## Instruksi Menambahkan Screenshot

1. Ambil screenshot dari setiap halaman aplikasi
2. Simpan dengan nama-nama berikut:
   - `dashboard.png` - Dashboard
   - `daftar_resep.png` - Daftar Resep
   - `tambah_resep.png` - Tambah Resep
   - `detail_resep.png` - Detail Resep
3. Tempatkan di folder `docs/screenshots/`
4. Screenshot akan otomatis terlihat di dokumentasi

## Spesifikasi Screenshot

- **Format**: PNG (recommended) atau JPG
- **Ukuran**: 1080 x 1920 pixel (standar mobile)
- **Aspect Ratio**: 9:16 (portrait mode)
- **Kualitas**: Tinggi (lossless jika PNG)
- **Device**: Gunakan emulator atau device untuk screenshot konsisten

---

*Dokumentasi screenshot ini ditulis untuk memenuhi requirements mata kuliah Pemrograman Berbasis Platform (PPB)*
*Tanggal Update: 9 Januari 2026*
