# Modul 2 & Modul 3 - Praktikum Pemrograman Mobile (Flutter)

---

## Modul 2 - Pengenalan dan Desain Framework Flutter

### Hasil Praktikum

1. **Layar Hello World (`lib/hello_world.dart`)**: Menampilkan teks `Hello World` di tengah layar menggunakan `Scaffold`, `AppBar`, dan `Center`.
2. **Layar Widget Column (`lib/column_widget.dart`)**: Menyusun teks `Kolom 1` sampai `Kolom 4` secara vertikal menggunakan widget `Column`.
3. **Layar Widget Row (`lib/row_widget.dart`)**: Menyusun teks `Row 1` sampai `Row 4` secara horizontal menggunakan widget `Row`.
4. **Layar Form Produk (`lib/ui/produk_form.dart`)**: Menampilkan form input `Kode Produk`, `Nama Produk`, dan `Harga` serta tombol `Simpan` yang menavigasi ke halaman detail produk.
5. **Layar Detail Produk (`lib/ui/produk_detail.dart`)**: Menampilkan data `Kode Produk`, `Nama Produk`, dan `Harga Produk` yang dikirim dari halaman form.
6. **Layar List Data Produk (`lib/ui/produk_page.dart`)**: Menampilkan daftar produk (`Kulkas`, `Playstation`, `Radio`) menggunakan `ListView` berisi `Card` dan `ListTile`.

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
