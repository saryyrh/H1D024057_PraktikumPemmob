# Praktikum Pemrograman Mobile (Flutter)

---

## Modul 2 - Pengenalan dan Desain Framework Flutter

### Hasil Praktikum

1. **Layar Hello World (`lib/hello_world.dart`)**: Menampilkan teks `Hello World` di tengah layar menggunakan `Scaffold`, `AppBar`, dan `Center`.
2. **Layar Widget Column (`lib/column_widget.dart`)**: Menyusun teks `Kolom 1` sampai `Kolom 4` secara vertikal menggunakan widget `Column`.
3. **Layar Widget Row (`lib/row_widget.dart`)**: Menyusun teks `Row 1` sampai `Row 4` secara horizontal menggunakan widget `Row`.
4. **Layar Form Produk (`lib/ui/produk_form.dart`)**: Menampilkan form input `Kode Produk`, `Nama Produk`, dan `Harga`.
5. **Layar Detail Produk (`lib/ui/produk_detail.dart`)**: Menampilkan detail data produk.
6. **Layar List Data Produk (`lib/ui/produk_page.dart`)**: Menampilkan daftar produk menggunakan `ListView` berisi `Card` dan `ListTile`.

### Bukti Tampilan Layar

- Layar 1 (Hello World):

  ![Hello World](screenshots/hello_world.png)

- Layar 2 (Widget Column):

  ![Widget Column](screenshots/column_widget.png)

- Layar 3 (Widget Row):

  ![Widget Row](screenshots/row_widget.png)

- Layar 4 (Form Produk):

  ![Form Produk](screenshots/produk_form.png)

- Layar 5 (Detail Produk):

  ![Detail Produk](screenshots/produk_detail.png)

- Layar 6 (List Data Produk):

  ![List Data Produk](screenshots/produk_page.png)

---

## Modul 3 - Routes, Side Menu, Login dan Local Storage

### Hasil Praktikum

1. **Layar Login (`lib/login_page.dart`)**: Menampilkan form login (`Username` dan `Password`), validasi kredensial `admin`/`admin`, penyimpanan username ke local storage menggunakan `SharedPreferences`, serta dialog konfirmasi sebelum berpindah halaman.
2. **Layar Home (`lib/home_page.dart`)**: Membaca username yang tersimpan dari `SharedPreferences` untuk ditampilkan pada layar utama (`Ini adalah halaman User admin`) dan menyertakan `Sidemenu`.
3. **Side Menu (`lib/sidemenu.dart`)**: Menampilkan `Drawer` berisi menu navigasi menuju `HomePage` dan `AboutPage`.
4. **Layar About (`lib/about_page.dart`)**: Menampilkan halaman informasi (`Ini adalah halaman About`) lengkap dengan `Sidemenu`.

### Bukti Tampilan Layar

- Layar 1 (Login Page):

  ![Login Page](screenshots/login_page.png)

- Layar 2 (Home Page):

  ![Home Page](screenshots/home_page.png)

- Layar 3 (Side Menu):

  ![Side Menu](screenshots/sidemenu.png)

- Layar 4 (About Page):

  ![About Page](screenshots/about_page.png)

---

## Modul 4 - Operasi CRUD dengan API CodeIgniter 4 (Aplikasi Toko Kita)

### Hasil Praktikum

1. **Model Data (`lib/model/`)**: Membuat model `Login` (`login.dart`), `Registrasi` (`registrasi.dart`), dan `Produk` (`produk.dart`) beserta factory `fromJson` untuk parsing data JSON API.
2. **Layar Registrasi (`lib/ui/registrasi_page.dart`)**: Form registrasi dengan validasi input `Nama` (minimal 3 karakter), `Email` (format email valid), `Password` (minimal 6 karakter), dan `Konfirmasi Password`.
3. **Layar Login Toko Kita (`lib/ui/login_page.dart`)**: Form login dengan validasi `Email` dan `Password` serta tautan `Registrasi` menuju `RegistrasiPage`.
4. **Layar List Produk (`lib/ui/produk_page.dart`)**: Menampilkan daftar produk (`Kamera`, `Kulkas`, `Mesin Cuci`) menggunakan `ItemProduk`, tombol tambah (`+`) menuju `ProdukForm`, serta `Drawer` dengan menu `Logout`.
5. **Layar Detail Produk (`lib/ui/produk_detail.dart`)**: Menampilkan kode, nama, dan harga produk beserta tombol `EDIT` (membuka `ProdukForm` mode ubah) dan `DELETE` (dialog konfirmasi hapus).
6. **Layar Tambah & Ubah Produk (`lib/ui/produk_form.dart`)**: Mendukung dua mode yaitu `TAMBAH PRODUK` (`SIMPAN`) dan `UBAH PRODUK` (`UBAH`) lengkap dengan validasi field.

### Bukti Tampilan Layar

- Layar 1 (Registrasi):

  ![Registrasi Toko Kita](screenshots/toko_registrasi.png)

- Layar 2 (Login Toko Kita):

  ![Login Toko Kita](screenshots/toko_login.png)

- Layar 3 (List Produk):

  ![List Produk](screenshots/toko_list_produk.png)

- Layar 4 (Tambah Produk):

  ![Tambah Produk](screenshots/toko_tambah_produk.png)

- Layar 5 (Detail Produk):

  ![Detail Produk](screenshots/toko_detail_produk.png)

- Layar 6 (Ubah Produk):

  ![Ubah Produk](screenshots/toko_ubah_produk.png)


---

## Modul 5 - Integrasi Rest API, Bloc, Helper, dan Dialog (Toko Kita)

### Hasil Praktikum

1. **Helper & Manajemen Token (`lib/helpers/`)**: Membuat `UserInfo` (`user_info.dart`) untuk menyimpan/menghapus token dan user ID di `SharedPreferences`, `AppException` (`app_exception.dart`), `Api` (`api.dart`) untuk request `POST`/`GET`/`DELETE`, dan `ApiUrl` (`api_url.dart`) berisi endpoint Rest API.
2. **Bloc Controller (`lib/bloc/`)**: Membuat `RegistrasiBloc`, `LoginBloc`, `LogoutBloc`, dan `ProdukBloc` (`getProduks`, `addProduk`, `updateProduk`, `deleteProduk`).
3. **Common Dialog Widget (`lib/widget/`)**: Membuat `SuccessDialog` (`success_dialog.dart`) dan `WarningDialog` (`warning_dialog.dart`) untuk menampilkan status `SUKSES` dan `GAGAL`.
4. **Integrasi UI & Autentikasi (`lib/main.dart`, `lib/ui/`)**: Mengecek status login di `MyApp`, mengintegrasikan registrasi, login, logout, `FutureBuilder` pada `ProdukPage`, simpan/ubah pada `ProdukForm`, serta hapus produk pada `ProdukDetail` (dengan tombol `EDIT` hijau dan `DELETE` merah).

### Bukti Tampilan Layar

- Layar 1 (Dialog Sukses Registrasi):

  ![Dialog Sukses](screenshots/toko_sukses_dialog.png)

- Layar 2 (Dialog Gagal Login):

  ![Dialog Gagal](screenshots/toko_gagal_dialog.png)

- Layar 3 (Detail Produk - Tombol EDIT Hijau & DELETE Merah):

  ![Detail Produk](screenshots/toko_detail_produk.png)
