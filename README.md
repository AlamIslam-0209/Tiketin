# Tiketin Desktop

Aplikasi desktop pemesanan dan pengelolaan tiket acara berbasis **Java** dan **JavaFX** yang terhubung langsung ke database **MySQL**. Aplikasi ini dibuat untuk menghubungkan pembeli tiket, penyelenggara acara (*Organizer*), dan *Admin* dalam satu aplikasi yang ringan, rapi, dan jalan di Windows, macOS, maupun Linux.

---

## Daftar Isi

- [Tentang Aplikasi](#tentang-aplikasi)
- [Fitur-Fitur Aplikasi](#fitur-fitur-aplikasi)
- [Teknologi yang Dipakai](#teknologi-yang-dipakai)
- [Struktur Folder](#struktur-folder)
- [Class Diagram](#class-diagram)
- [Cara Instalasi & Menjalankan Aplikasi](#cara-instalasi--menjalankan-aplikasi)
- [Jika Ada Kendala](#jika-ada-kendala)

---

## Tentang Aplikasi

**Tiketin** adalah aplikasi untuk mencari acara (seperti konser, seminar, wisata, festival, dan olahraga), memesan tiket, sampai mengelola acara dan memverifikasi pembayaran langsung dari desktop.

Di dalam aplikasi ini ada **3 peran (*role*)** yang saling terhubung:

1. **Pengunjung / Pengguna (`user`)**: Bisa lihat-lihat daftar acara tanpa login dulu, lalu setelah masuk akun bisa pesan tiket (acara berbayar maupun gratis), lihat kode *e-ticket*, atur profil, dan mengajukan diri jadi *Organizer*.
2. **Organizer (`organizer`)**: Punya menu **Kelola Acara** untuk menambah/mengubah/menghapus acara, mengatur nomor rekening bank atau QRIS, serta mengecek dan menyetujui pesanan tiket yang masuk.
3. **Admin (`admin`)**: Mengelola jalannya sistem lewat menu **Admin** untuk meninjau pengajuan *Organizer* baru (bisa disetujui atau ditolak dengan alasan), melihat daftar akun pengguna, dan memoderasi semua acara yang tayang.

Semua halaman tampil di dalam **satu jendela utama saja** (tidak buka-tutup banyak *window* baru), jadi alurnya terasa lebih nyaman dan rapi.

---

## Fitur-Fitur Aplikasi

### 1. Pengunjung (Tamu) & Masuk / Daftar
- **Katalog Acara (`Acara`)**: Menampilkan daftar acara lengkap dengan foto poster rasio **4:3** yang utuh (tidak terpotong). Urutan kartunya otomatis mendahulukan acara yang **masih aktif**, baru kemudian yang kuotanya **habis**, dan terakhir acara yang sudah **berakhir**.
- **Pencarian, Kategori, Urutkan & Filter Spesifik**:
  - Bisa cari acara cepat lewat bilah pencarian (mendukung pintasan `Ctrl+K` di Windows/Linux atau `⌘K` di macOS).
  - Bisa pilih tab kategori (`Semua`, `Konser`, `Seminar`, `Wisata`, `Festival`, `Olahraga`) dan urutkan berdasarkan tanggal terdekat, harga termurah/termahal, atau kuota terbanyak.
  - Ada tombol **Filter** untuk menyaring lebih detail berdasarkan jadwal, rentang harga, lokasi/kota, penyelenggara, dan hanya menampilkan acara yang tiketnya masih ada.
- **Masuk & Daftar (`AuthView`)**: Form login dan buat akun baru langsung berada di dalam satu halaman (username minimal 3 huruf tanpa spasi, password minimal 6 karakter).

### 2. Pengguna (Pembeli & Pemohon Organizer)
- **Pesan Tiket 2 Kolom (`OrderCheckoutView`)**:
  - **Sisi kiri**: Menampilkan poster acara (bisa diklik untuk diperbesar), info jadwal & lokasi, deskripsi acara, serta tombol `- / +` untuk memilih jumlah tiket (maksimal 10 tiket per pesanan).
  - **Sisi kanan**: Menampilkan pilihan pembayaran yang disediakan penyelenggara, mulai dari **QRIS** (kode QR otomatis menyesuaikan total harga) sampai **Transfer Bank** dengan tombol **Salin Nomor**, plus kotak *drag & drop* untuk unggah foto bukti bayar (`PNG`, `JPG`, `JPEG`, `WEBP`, `GIF`, maks. 5 MB).
  - **Acara Gratis**: Kalau harga tiketnya `Rp 0`, bagian metode pembayaran dan unggah bukti otomatis disembunyikan sehingga tinggal klik **Konfirmasi Pesanan**.
- **Tiket Saya (`MyTicketsView`)**:
  - Menampilkan ringkasan total pesanan, tiket aktif, dan pesanan yang masih menunggu konfirmasi.
  - Pesanan bisa difilter berdasarkan status (`Semua`, `Menunggu`, `Berhasil`, `Terpakai`, `Dibatalkan`).
  - Status pesanan yang sudah `Berhasil` akan **otomatis berubah jadi `Terpakai`** kalau tanggal dan jam acaranya sudah lewat.
  - Kode *e-ticket* bisa langsung disalin sekali klik, dan bukti bayar yang diunggah bisa dilihat kembali lewat tombol **Lihat Bukti**.
- **Pengaturan Akun (`Pengaturan`)**: Bisa mengganti foto profil (klik atau seret file gambar), nama lengkap, username, organisasi, bio, serta password baru dengan pratinjau kartu profil secara langsung.
- **Daftar Organizer (`Daftar Organizer`)**: Pengguna biasa bisa mendaftar jadi *Organizer* dengan mengisi biodata penyelenggara sekaligus melampirkan **Proposal Acara Perdana** beserta posternya. Jika pengajuan sempat ditolak Admin, catatan alasannya akan muncul di bagian atas halaman dan isi form sebelumnya otomatis tersimpan agar mudah diperbaiki lalu dikirim ulang.

### 3. Organizer (Studio Kelola Acara)
- **Ringkasan Statistik**: Menampilkan 4 kartu ringkasan (*Total Acara*, *Pesanan Masuk*, *Menunggu*, dan total *Pendapatan*).
- **Kelola Acara (CRUD)**: Tambah acara baru, edit detail acara, atau hapus acara melalui form dialog lengkap dengan unggah poster `4:3`.
- **Tab Rekening**: Pengaturan metode pembayaran dibuat 2 kolom — sebelah kiri untuk menambah rekening bank, *e-wallet*, atau QRIS baru, dan sebelah kanan untuk melihat atau menghapus rekening yang sedang aktif.
- **Tab Pesanan (Akordeon)**: Setiap pesanan masuk tampil ringkas dalam daftar yang bisa diklik untuk melihat detail pembeli, kode *e-ticket*, dan tombol **Lihat Bukti**. Organizer bisa memilih **Setujui** (tiket pembeli langsung aktif dan pendapatan bertambah) atau **Tolak** (pesanan dibatalkan dan kuota tiket otomatis dikembalikan ke acara).

### 4. Admin
- **Statistik Sistem**: Menampilkan jumlah pengajuan menunggu, total pengguna, acara publik, dan *Organizer* aktif.
- **Tab Pengajuan**: Admin dapat memeriksa proposal acara perdana beserta memperbesar gambar posternya. Jika disetujui, status pemohon langsung naik menjadi `organizer` dan acara perdananya otomatis terbit ke katalog. Jika ditolak, Admin wajib mengisi alasan penolakan agar bisa diperbaiki pemohon.
- **Tab Pengguna (*Read-Only*)**: Menampilkan daftar seluruh akun beserta filter peran (`Admin`, `Organizer`, `User`) dalam mode baca-saja agar hak akses akun tetap aman.
- **Tab Acara**: Memantau dan memoderasi (edit/hapus) semua acara yang beredar di aplikasi.

### 5. Pembatasan Hak Akses & Keamanan Stok
- **Pembatasan Akses Peran**: Akun biasa tidak bisa membuka menu `Kelola Acara` maupun `Admin`, sedangkan akun `Admin` tidak bisa memesan tiket agar peran pengelola dan pembeli tetap terpisah.
- **Pengurangan Kuota Aman**: Saat pesanan dibuat di database, sistem mengunci baris acara sementara dalam satu transaksi SQL supaya kuota tiket tidak minus atau rebutan (*overselling*).

---

## Teknologi yang Dipakai

- **Java 17**
- **JavaFX 21** 
- **Apache Maven** 
- **MySQL / MariaDB** + driver **MySQL Connector/J 8.4.0**

---

## Struktur Folder

```text
Tiketin/
├── pom.xml                         # Pengaturan Maven & library JavaFX 21 / MySQL
├── database.sql                    # File SQL untuk membuat database & tabel tiketin_db2
├── run.bat                         # Shortcut menjalankan aplikasi di Windows
├── run.sh / run.command            # Shortcut menjalankan aplikasi di macOS & Linux
├── uploads/
│   ├── events/                     # Folder gambar poster acara
│   ├── proofs/                     # Folder gambar bukti pembayaran
│   └── avatars/                    # Folder foto profil pengguna
└── src/main/
    ├── resources/
    │   ├── database.properties     # Pengaturan koneksi database MySQL
    │   └── styles/tiketin.css      # File CSS tampilan antarmuka
    └── java/com/tiketin/
        ├── Main.java               # File utama untuk menjalankan jendela aplikasi
        ├── config/                 # DatabaseConfig.java (koneksi MySQL)
        ├── model/                  # User, Event, Order, Ticket, Payment, Application
        ├── dao/                    # Query & transaksi database untuk tiap model
        ├── ui/                     # MainFrame, tema warna/ikon, komponen, dialog, & halaman
        └── util/                   # SessionManager, format rupiah/tanggal, generator QR & kode tiket
```

---

## Class Diagram

![Class Diagram Tiketin Desktop](./Class-Diagram-Tiketin.png)

Secara garis besar, kelas-kelas utama dibagi menjadi dua bagian agar kode lebih rapi:
- **Bagian `model`**: Berisi representasi data utama (`User`, `Event`, `Order`, `Ticket`, `Payment`, `Application`) lengkap dengan relasinya (misalnya satu `User` bisa membuat banyak `Order`, dan satu `Order` menghasilkan satu atau lebih `Ticket`).
- **Bagian `dao` + `DatabaseConfig` & `SessionManager`**: Mengurus query ke database MySQL dan menyimpan data akun yang sedang login supaya bagian tampilan (`ui`) tidak bercampur langsung dengan kode SQL.

---

## Cara Instalasi & Menjalankan Aplikasi

### Yang Perlu Disiapkan Dulu
1. **JDK 17 atau lebih baru** (bisa dicek lewat terminal dengan `java -version`).
2. **Apache Maven 3.8+** (dicek lewat `mvn -version`).
3. **MySQL / MariaDB** — paling mudah pakai **XAMPP** atau **Laragon** lalu jalankan layanan MySQL di port `3306`.

### Langkah 1 — Clone Repository & Pindah ke Branch `feat/desktop`
Buka terminal / Command Prompt, lalu jalankan:
```bash
git clone https://github.com/AlamIslam-0209/Tiketin.git
cd Tiketin
git checkout feat/desktop
```

### Langkah 2 — Import File `.sql` ke Database
1. Pastikan **MySQL** di XAMPP / Laragon sudah dalam kondisi **Start / Running**.
2. Import file `.sql` yang ada di repository untuk membuat database `tiketin_db2` beserta tabel-tabelnya:
   - **Cara 1 (via phpMyAdmin)**: Buka `http://localhost/phpmyadmin` di browser → masuk ke menu **Import** → pilih file `.sql` dari folder proyek → klik **Go / Kirim**.
   - **Cara 2 (via Terminal / CMD)**:
     ```bash
     mysql -u root < database.sql
     ```
     *(Kalau MySQL Anda memakai password, gunakan `mysql -u root -p < database.sql` lalu ketik password-nya.)*

### Langkah 3 — Cek Konfigurasi Database
Buka file `src/main/resources/database.properties` dan pastikan isinya sesuai dengan pengaturan MySQL di laptop Anda (default XAMPP/Laragon biasanya user `root` dengan password kosong):

```properties
db.host=127.0.0.1
db.port=3306
db.name=tiketin_db2
db.user=root
db.password=
```

### Langkah 4 — Jalankan Aplikasi
> Saat baru pertama kali dijalankan, pastikan ada koneksi internet sebentar karena Maven akan mengunduh library JavaFX dan driver MySQL secara otomatis.

- **Di Windows**: Klik ganda file `run.bat` atau ketik di CMD/PowerShell:
  ```bat
  run.bat
  ```
- **Di macOS**: Klik ganda `run.command` atau jalankan di terminal:
  ```bash
  chmod +x run.sh run.command
  ./run.sh
  ```
- **Di Linux**:
  ```bash
  chmod +x run.sh
  ./run.sh
  ```
- **Atau langsung pakai Maven (semua OS)**:
  ```bash
  mvn javafx:run
  ```

Jika berhasil, jendela aplikasi **Tiketin** akan terbuka dan muncul notifikasi hijau *"Terhubung ke database Tiketin."* di pojok kanan atas.

---

## Jika Ada Kendala

- **Muncul error "Gagal terhubung ke database MySQL"**: Cek lagi apakah MySQL di XAMPP/Laragon sudah dijalankan, database `tiketin_db2` sudah di-import, dan username/password di `database.properties` sudah cocok.
- **`mvn` tidak dikenali di terminal**: Pastikan Maven sudah diinstal dan folder `bin` Maven sudah dimasukkan ke *Environment Variables (PATH)*.
- **Gagal compile karena versi Java**: Pastikan yang aktif adalah Java 17 ke atas (`java -version`), bukan Java 8 atau 11.
- **Foto acara tidak tampil**: Pastikan menjalankan aplikasi dari folder utama proyek (`Tiketin/`) supaya folder `uploads/` terbaca dengan benar.
