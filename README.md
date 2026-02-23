# Takjil Express - Shopping Reminder App - Flutter 🌙
* **Nama**: Muhammad Vivaldi Rasyid
* **NIM**: 103012400249
* **Kelas**: IF-48-07
---

### 1. Deskripsi Aplikasi
**Takjil Express** adalah aplikasi berbasis Flutter yang dirancang khusus sebagai pengingat belanja (*shopping reminder*) menu berbuka puasa di bulan Ramadhan. Aplikasi ini membantu pengguna untuk melihat daftar menu takjil yang tersedia secara *real-time* melalui integrasi API eksternal dan mencatat item-item yang ingin dibeli ke dalam keranjang belanja pribadi.

Aplikasi ini dibangun dengan arsitektur yang terstruktur, menggunakan *reusable widgets*, dan menerapkan *state management* yang efisien sesuai dengan standar industri.
---

### 2. Fitur Utama (Implementasi CRUD)
Aplikasi ini mengimplementasikan operasi **CRUD** (Create, Read, Update, Delete) pada sistem penyimpanan lokal (*Local Storage*) untuk mengelola keranjang belanja pengguna:

* **Read (Membaca Data)**: 
    * Menampilkan daftar takjil yang diambil dari **External API** (TheMealDB) pada layar utama.
    * Menampilkan daftar item yang telah dipilih di dalam layar Keranjang Belanja.
* **Create (Menambah Data)**: 
    * Menambahkan menu takjil pilihan dari pasar ke dalam Keranjang Belanja lokal dengan menyertakan catatan awal.
* **Update (Memperbarui Data)**: 
    * Fitur untuk mengubah atau memperbarui catatan belanja pada item yang sudah ada di dalam keranjang (misalnya: mengubah jumlah pesanan atau catatan khusus).
* **Delete (Menghapus Data)**: 
    * Menghapus item takjil tertentu dari daftar keranjang belanja jika sudah dibeli atau tidak jadi dipesan.

---

### 3. Teknologi yang Digunakan
* **State Management**: GetX.
* **Penyimpanan Data**: GetStorage (Local Storage) & External API (TheMealDB).
* **Networking**: Dio (HTTP Client) untuk komunikasi dengan API.
* **Navigasi**: Sistem navigasi antar layar (Home & Keranjang) menggunakan GetX.

---

### 4. Screenshot Aplikasi
1. **Layar Utama (Market)**:

![alt text](image.png)

2. **Layar Keranjang (Shopping List)**: 

![alt text](image-1.png)

3. **Fitur Edit Catatan**: 

![alt text](image-2.png)

---

### 5. Cara Menjalankan Aplikasi
Berikut adalah langkah-langkah untuk menjalankan aplikasi ini di lingkungan lokal Anda:

1. Pastikan Anda telah menginstal **Flutter SDK** versi terbaru.
2. Buka direktori proyek ini melalui terminal atau IDE favorit Anda.
3. Jalankan perintah `flutter pub get` untuk mengunduh seluruh dependensi.
4. Hubungkan emulator Android/iOS atau perangkat fisik.
5. Jalankan aplikasi dengan mengetik perintah `flutter run` pada terminal.
6. Aplikasi akan diluncurkan dan siap digunakan sebagai pengingat belanja takjil Anda!

---

Dokumentasi Video : https://youtu.be/MXQEIcl9IqI
