# COTS - Cookbook of The Season

**COTS** adalah aplikasi Flutter untuk mengelola dan berbagi resep masakan. Aplikasi ini memungkinkan pengguna untuk melihat, menambahkan, dan mempelajari resep makanan dari berbagai kategori.

## Fitur Utama

- 📊 **Dashboard** - Menampilkan statistik resep (Total Resep, Sarapan, Makan Siang & Malam, Dessert)
- 📝 **Daftar Resep** - Menampilkan list resep dengan fitur pencarian dan filter berdasarkan kategori
- ➕ **Tambah Resep** - Form untuk menambahkan resep baru dengan detail lengkap
- 🔍 **Detail Resep** - Menampilkan informasi lengkap resep termasuk bahan-bahan dan langkah-langkah

## Dokumentasi UI/UX

### 1. Dashboard
Halaman utama yang menampilkan ringkasan statistik resep.

![Dashboard](docs/screenshots/dashboard.png)

**Fitur:**
- Total jumlah resep: 13
- Breakdown kategori resep (Sarapan 4, Makan Siang & Malam 7, Dessert 2)
- Daftar resep terbaru dengan quick access
- Tombol "Daftar Resep" untuk melihat semua resep
- Tombol floating action untuk menambah resep baru

### 2. Daftar Resep
Halaman untuk melihat semua resep dengan fitur filter dan pencarian.

![Daftar Resep](docs/screenshots/daftar_resep.png)

**Fitur:**
- Pencarian resep berdasarkan nama atau bahan
- Filter kategori aktif (Semua, Sarapan, Makan Siang, Makan Malam, Dessert)
- Menampilkan nama resep, kategori, dan durasi memasak (20 Menit)
- Navigation ke halaman detail resep
- Resep ditampilkan dalam list cards yang rapi

### 3. Tambah Resep
Form untuk menambahkan resep baru ke aplikasi.

![Tambah Resep](docs/screenshots/tambah_resep.png)

**Fitur:**
- Input judul resep (text field)
- Pilihan kategori dari dropdown selector
- Text area untuk bahan-bahan dengan helper text contoh
- Text area untuk langkah-langkah memasak dengan helper text contoh
- Validasi form sebelum submit
- Layout yang user-friendly dengan spacing yang konsisten

### 4. Detail Resep
Halaman yang menampilkan informasi lengkap tentang suatu resep.

![Detail Resep](docs/screenshots/detail_resep.png)

**Fitur:**
- Judul resep dan kategori badge
- Daftar bahan-bahan dengan format bullet points
- Langkah-langkah memasak dengan nomor urut dalam lingkaran
- Catatan atau tips memasak (Catatan section)
- Tombol "Edit" untuk mengubah resep
- Scroll view untuk konten yang panjang

**Contoh Resep:**
Resep "Rujak Es Krim Fahmi" dengan kategori Dessert, berisi 9 bahan-bahan, 4 langkah-langkah, dan catatan "Semoga Enak Ibu Ibu, Selamat Dicoba"

## Struktur Folder

```
lib/
├── main.dart                 # Entry point aplikasi
├── core/
│   └── api/                 # API dan network layer
├── design_system/           # Design tokens
│   ├── colors.dart         # Palette warna
│   ├── spacing.dart        # Spacing tokens
│   └── typography.dart     # Typography styles
├── models/
│   └── recipe.dart         # Data model untuk Recipe
├── presentation/           # UI screens
│   ├── add_recipe/        # Screen untuk menambah resep
│   ├── dashboard/         # Home/Dashboard screen
│   ├── recipe_detail/     # Detail resep screen
│   └── recipe_list/       # List resep screen
└── providers/
    └── recipe_provider.dart # State management
```

## State Management

Aplikasi ini menggunakan **Riverpod** atau **Provider** untuk state management, yang memungkinkan:
- Reactive data flow
- Efficient rebuild management
- Easy dependency injection
- Testability

## Design System

Aplikasi mengikuti design system yang konsisten dengan:
- **Color Palette** yang terdefenisi di `design_system/colors.dart`
- **Spacing System** untuk konsistensi layout di `design_system/spacing.dart`
- **Typography** yang terstandar di `design_system/typography.dart`

## Getting Started

Untuk menjalankan aplikasi ini:

```bash
# Clone repository
git clone <repository-url>
cd cots

# Install dependencies
flutter pub get

# Run aplikasi
flutter run
```

## Requirements

- Flutter SDK: ^3.0.0 atau lebih baru
- Dart SDK: ^3.0.0 atau lebih baru
- Target Platform: iOS, Android, Web, Linux, macOS

## Resources

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)
- [Flutter Documentation](https://docs.flutter.dev/)

## Author

**PPB 2311104074 - Fahmi Hasan Asagaf**

---

*Last Updated: 9 Januari 2026*
