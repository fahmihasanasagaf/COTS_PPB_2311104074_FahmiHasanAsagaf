# Dokumentasi COTS - Cookbook of The Season

## Dokumentasi Lengkap Aplikasi

Aplikasi **COTS (Cookbook of The Season)** adalah aplikasi mobile berbasis Flutter yang dirancang untuk memudahkan pengguna dalam mengelola dan berbagi resep masakan.

## Tujuan Aplikasi

Aplikasi ini bertujuan untuk:
1. Menyediakan platform yang mudah digunakan untuk mengakses resep masakan
2. Memungkinkan pengguna menambahkan resep pribadi mereka
3. Mengorganisir resep berdasarkan kategori makanan
4. Memberikan informasi lengkap tentang bahan-bahan dan langkah-langkah memasak

## Fitur-Fitur Aplikasi

### 1. Dashboard
- **Deskripsi**: Halaman utama yang menampilkan overview dari seluruh resep
- **Komponen**:
  - Total jumlah resep (counter)
  - Breakdown resep per kategori
  - Daftar resep terbaru
- **Navigasi**: Tombol floating action untuk menambah resep, button untuk melihat semua resep

### 2. Daftar Resep (Recipe List)
- **Deskripsi**: Halaman yang menampilkan semua resep dengan fitur pencarian dan filter
- **Fitur**:
  - Search bar untuk mencari resep berdasarkan nama
  - Filter chips untuk kategori (Semua, Sarapan, Makan Siang, Makan Malam, Dessert)
  - List view dengan thumbnail, nama, kategori, dan durasi
- **Interaksi**: Tap pada resep untuk melihat detail

### 3. Tambah Resep (Add Recipe)
- **Deskripsi**: Form untuk menambahkan resep baru
- **Input Fields**:
  - Judul Resep (text input)
  - Kategori (dropdown selector)
  - Bahan-bahan (multiline text)
  - Langkah-langkah (multiline text)
- **Validasi**: Form validation sebelum submit

### 4. Detail Resep (Recipe Detail)
- **Deskripsi**: Halaman lengkap yang menampilkan semua informasi tentang satu resep
- **Informasi yang ditampilkan**:
  - Judul resep dan kategori (badge)
  - Daftar bahan-bahan (bullet points)
  - Langkah-langkah memasak (numbered list)
  - Catatan/tips memasak
- **Interaksi**: Button "Edit" untuk mengubah resep, back navigation

## Kategori Resep

Aplikasi mendukung 4 kategori utama:
1. **Sarapan** - Makanan untuk menu pagi
2. **Makan Siang** - Makanan untuk menu tengah hari
3. **Makan Malam** - Makanan untuk menu malam
4. **Dessert** - Makanan penutup dan camilan manis

## Arsitektur Aplikasi

### Struktur Folder

```
lib/
├── main.dart                    # Entry point
├── core/
│   └── api/                    # API layer
├── design_system/              # Design tokens
│   ├── colors.dart
│   ├── spacing.dart
│   └── typography.dart
├── models/
│   └── recipe.dart            # Data model
├── presentation/              # UI Layer
│   ├── add_recipe/
│   ├── dashboard/
│   ├── recipe_detail/
│   └── recipe_list/
└── providers/
    └── recipe_provider.dart   # State management
```

### Data Model

**Recipe Model**:
```dart
class Recipe {
  final String id;
  final String title;
  final String category;
  final List<String> ingredients;
  final List<String> steps;
  final String notes;
  final DateTime createdAt;
}
```

### State Management

Aplikasi menggunakan **Riverpod** untuk state management dengan fitur:
- Reactive state updates
- Dependency injection
- Provider composition
- Easy testing

## Design System

Aplikasi mengikuti design principles yang konsisten:

### Colors (`design_system/colors.dart`)
- Primary Color: Brand color utama
- Secondary Color: Supporting color
- Neutral Colors: Gray scale untuk text dan backgrounds
- Status Colors: Green (success), Red (error), Orange (warning)

### Spacing (`design_system/spacing.dart`)
- xs: 4px
- sm: 8px
- md: 16px
- lg: 24px
- xl: 32px

### Typography (`design_system/typography.dart`)
- Display: Large headings
- Headline: Section headers
- Body: Main text content
- Caption: Small supporting text

## Cara Menggunakan Aplikasi

### 1. Melihat Dashboard
- Buka aplikasi
- Dashboard akan menampilkan statistik resep
- Swipe untuk melihat resep terbaru

### 2. Mencari Resep
- Tap tombol "Daftar Resep" atau navigasi ke Recipe List
- Gunakan search bar untuk mencari resep
- Tap filter chips untuk menyaring berdasarkan kategori

### 3. Menambahkan Resep Baru
- Tap tombol FAB (+) atau menu "Tambah Resep"
- Isi formulir dengan informasi resep
- Pilih kategori dari dropdown
- Tap "Simpan" untuk menambahkan resep

### 4. Melihat Detail Resep
- Dari Recipe List, tap resep yang ingin dilihat
- Halaman detail akan menampilkan semua informasi
- Scroll untuk melihat bahan-bahan dan langkah-langkah lengkap
- Tap "Edit" untuk mengubah resep (jika diperlukan)

## Teknologi yang Digunakan

- **Framework**: Flutter
- **Language**: Dart
- **State Management**: Riverpod / Provider
- **Architecture**: Clean Architecture / MVVM
- **Platform**: iOS, Android, Web, Linux, macOS

## Development Guidelines

### Code Style
- Mengikuti Dart style guide
- Menggunakan meaningful variable names
- Menambahkan dokumentasi untuk public methods

### Testing
- Unit tests untuk models dan providers
- Widget tests untuk UI components
- Integration tests untuk user flows

### Commit Messages
Format: `[type]: description`
- `feat`: Fitur baru
- `fix`: Bug fix
- `docs`: Dokumentasi
- `refactor`: Perubahan kode tanpa fitur baru
- `test`: Menambah test

## Troubleshooting

### Aplikasi tidak berjalan
```bash
flutter clean
flutter pub get
flutter run
```

### Error pada hot reload
- Restart aplikasi dengan `flutter run` ulang
- Pastikan tidak ada syntax error dengan `flutter analyze`

### Data tidak tersimpan
- Pastikan implementasi state management sudah benar
- Cek provider initialization di main.dart

## Kontribusi

Untuk berkontribusi ke proyek ini:
1. Buat branch baru: `git checkout -b feature/nama-fitur`
2. Lakukan perubahan dan commit
3. Push ke branch: `git push origin feature/nama-fitur`
4. Buat Pull Request

## Informasi Proyek

- **Nama Proyek**: COTS - Cookbook of The Season
- **Student ID**: 2311104074
- **Nama**: Fahmi Hasan Asagaf
- **Mata Kuliah**: Pemrograman Berbasis Platform (PPB)
- **Tanggal Update**: 9 Januari 2026

## FAQ

**Q: Bagaimana cara menghapus resep?**
A: Fitur delete dapat diakses dari halaman detail resep melalui menu options.

**Q: Apakah data tersimpan di server?**
A: Saat ini data tersimpan secara lokal. Integrasi backend dapat ditambahkan di masa depan.

**Q: Apakah aplikasi bisa offline?**
A: Ya, aplikasi dirancang untuk bekerja offline dengan data yang sudah tersimpan.

---

*Dokumentasi ini ditulis untuk memenuhi requirements mata kuliah Pemrograman Berbasis Platform (PPB)*
