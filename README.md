#  Spendly Frontend

Frontend aplikasi **Spendly**, sebuah aplikasi manajemen keuangan pribadi (Personal Finance) yang dikembangkan menggunakan **Flutter** dengan menerapkan **Feature-First Clean Architecture** dan **Flutter Bloc** sebagai state management.

Aplikasi ini memungkinkan pengguna untuk mencatat pemasukan dan pengeluaran, mengelola dompet (wallet), kategori transaksi, melihat dashboard keuangan, statistik, serta mengatur preferensi aplikasi melalui antarmuka yang modern dan responsif.

---

#  Tampilan Aplikasi

> Tambahkan screenshot aplikasi di sini setelah project selesai.

```
assets/screenshots/
├── login.png
├── dashboard.png
├── wallet.png
├── transaction.png
├── statistics.png
└── settings.png
```

---

#  Fitur

###  Authentication
- Login
- Register
- Logout
- JWT Authentication
- Secure Token Storage

###  Dashboard
- Ringkasan saldo
- Total pemasukan
- Total pengeluaran
- Grafik bulanan
- Recent Transactions

###  Wallet
- Menampilkan daftar wallet
- Tambah wallet
- Edit wallet
- Hapus wallet

###  Category
- Kategori bawaan otomatis
- Tambah kategori
- Edit kategori
- Hapus kategori

###  Transaction
- Tambah transaksi
- Edit transaksi
- Hapus transaksi
- Filter berdasarkan jenis transaksi
- Pilih Wallet & Category

###  Statistics
- Line Chart Income vs Expense
- Pie Chart Pengeluaran per Kategori
- Ringkasan Statistik
- Filter Bulan

###  Settings
- Dark Mode
- Daily Reminder
- Reminder Time
- Currency
- Language
- Logout

---

#  Arsitektur

Project ini menggunakan **Feature-First Clean Architecture**.

```
lib/
│
├── core/
│   ├── constants/
│   ├── network/
│   ├── router/
│   ├── services/
│   └── theme/
│
├── features/
│   ├── auth/
│   ├── dashboard/
│   ├── wallet/
│   ├── category/
│   ├── transaction/
│   ├── statistics/
│   └── settings/
│
├── shared/
│   └── widgets/
│
└── main.dart
```

---

#  Teknologi

Framework

- Flutter
- Dart

State Management

- Flutter Bloc

Networking

- Dio

Routing

- Go Router

Storage

- Flutter Secure Storage
- Shared Preferences

Visualisasi

- fl_chart
- shimmer

Utilities

- intl

---

#  Cara Menjalankan

## 1. Clone Repository

```bash
git clone <repository-url>
```

Masuk ke folder project.

```bash
cd spendly_frontend
```

---

## 2. Install Dependency

```bash
flutter pub get
```

---

## 3. Jalankan Backend

Pastikan backend Laravel telah berjalan pada:

```
http://127.0.0.1:8000
```

---

## 4. Jalankan Aplikasi

```bash
flutter run
```

Untuk Flutter Web:

```bash
flutter run -d chrome
```

---

#  Dependency Utama

```yaml
flutter_bloc
dio
go_router
flutter_secure_storage
shared_preferences
fl_chart
shimmer
intl
```

---

#  Backend

Frontend terhubung dengan REST API Laravel.

Base URL:

```
http://127.0.0.1:8000/api
```

---

#  Struktur Fitur

| Fitur | Status |
|--------|--------|
| Authentication | ✅ |
| Dashboard | ✅ |
| Wallet | ✅ |
| Category | ✅ |
| Transaction | ✅ |
| Statistics | ✅ |
| Settings | ✅ |

---

#  Developer

**Rachel Anastasya Maharani B.**

Mahasiswa Teknik Informatika  
Universitas Dipa Makassar

---

#  Lisensi

Project ini dikembangkan untuk keperluan akademik sebagai bagian dari tugas/skripsi dan tidak diperuntukkan untuk penggunaan komersial.