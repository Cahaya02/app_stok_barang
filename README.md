# 📊 Stok Barang Dashboard

Aplikasi manajemen stok barang real-time dengan interface dashboard yang intuitif, dibangun menggunakan Flutter.

## ✨ Fitur Utama

- 📈 **Dashboard Real-time**: Pantau stok barang secara langsung
- 📦 **Manajemen Stok**: Tambah, ubah, dan hapus data barang
- ⚠️ **Alert Stok Minimum**: Notifikasi otomatis ketika stok mencapai batas minimum
- 📊 **Statistik & Analytics**: Lihat total barang, nilai stok, dan laporan transaksi
- 🔍 **Pencarian & Filter**: Cari barang berdasarkan nama atau kategori
- 📝 **Riwayat Transaksi**: Catat setiap perubahan stok masuk dan keluar
- 💾 **Local Storage**: Data tersimpan secara lokal di perangkat

## 🎯 Fitur Layar

### 1. Dashboard
- Statistik total barang, stok warning, nilai stok total
- Daftar barang dengan stok minimum
- Transaksi terbaru

### 2. Daftar Stok
- Tampilan semua barang dengan filter kategori
- Pencarian real-time
- Akses cepat ke detail barang

### 3. Tambah Barang
- Form lengkap untuk menambah barang baru
- Input: nama, kategori, kuantitas, harga, stok minimum, satuan, deskripsi

### 4. Riwayat Transaksi
- Log lengkap semua transaksi
- Filter: Semua, Masuk, Keluar
- Informasi detail untuk setiap transaksi

## 🛠️ Tech Stack

- **Framework**: Flutter 3.0+
- **State Management**: Provider
- **Local Storage**: SharedPreferences
- **UI**: Material Design 3
- **Language**: Dart

## 📋 Requirements

- Flutter SDK >= 3.0.0
- Dart >= 3.0.0
- Android 5.0+ / iOS 11.0+

## 🚀 Instalasi

1. Clone repository
```bash
git clone https://github.com/Cahaya02/stok_barang_dashboard.git
cd stok_barang_dashboard
```

2. Install dependencies
```bash
flutter pub get
```

3. Jalankan aplikasi
```bash
flutter run
```

## 📱 Struktur Project

```
lib/
├── main.dart
├── models/
│   └── stock_model.dart
├── providers/
│   └── stock_provider.dart
├── services/
│   └── storage_service.dart
├── screens/
│   ├── dashboard_screen.dart
│   ├── stock_list_screen.dart
│   ├── add_stock_screen.dart
│   └── history_screen.dart
└── widgets/
    ├── stat_card.dart
    ├── warning_card.dart
    └── stock_card.dart
```

## 🎨 Desain

- Material Design 3
- Warna utama: Blue
- Responsive layout untuk berbagai ukuran layar
- Dark mode ready

## 💡 Cara Penggunaan

### Menambah Barang
1. Tap menu "Tambah"
2. Isi form dengan data barang
3. Tap "Tambah Barang"

### Melakukan Transaksi
1. Buka "Daftar Stok"
2. Tap tombol "Transaksi" pada barang
3. Pilih tipe (Masuk/Keluar)
4. Masukkan jumlah
5. Tap "Simpan"

### Melihat Riwayat
1. Tap menu "Riwayat"
2. Gunakan filter untuk menyaring transaksi
3. Lihat detail setiap transaksi

## 🔄 Update Data

Data secara otomatis tersimpan di local storage ketika:
- Menambah barang baru
- Melakukan transaksi (masuk/keluar)
- Memperbarui informasi barang

## 📄 Lisensi

MIT License - Silakan gunakan proyek ini untuk pembelajaran maupun komersial.

## 👨‍💻 Author

**Cahaya02** - [GitHub Profile](https://github.com/Cahaya02)

## 🤝 Kontribusi

Kontribusi sangat diterima! Silakan buat pull request atau buka issue untuk saran dan perbaikan.

---

**Dibuat dengan ❤️ menggunakan Flutter**