# MyPortfolio Mobile

MyPortfolio Mobile merupakan aplikasi sederhana berbasis Flutter yang dibuat sebagai bagian dari Individual Assignment 7 mata kuliah Pemrograman Berbasis Platform (PBP). Aplikasi ini menampilkan informasi pribadi pemilik portofolio serta beberapa menu aksi yang dapat digunakan untuk mengakses dan mengelola portofolio.

## Features
- Menampilkan informasi NPM, nama, dan kelas.
- Menampilkan menu aksi Lihat Proyek, Tambah Proyek, Lihat Pengalaman, Tambah Pengalaman, Tambah dan Logout.
- Menampilkan SnackBar sebagai feedback ketika tombol ditekan.
- Menggunakan warna berbeda untuk setiap tombol.
- Menggunakan color palette Old Copper, Butter Yellow, Nebula, dan Seashell.
- Menampilkan daftar dan detail Proyek serta Pengalaman yang diambil dari backend Django REST Framework.
- Login menggunakan token, dan menambah Proyek atau Pengalaman hanya bisa dilakukan setelah login.
- Logout dari drawer maupun kartu menu.


## Tech Stack
- **Flutter** – Framework untuk membangun aplikasi mobile.
- **Dart** – Bahasa pemrograman yang digunakan.
- **Material Design** – Komponen UI untuk tampilan aplikasi.
- **Django REST Framework** – Backend API (repository terpisah).
- **http** – Pemanggilan API dari Flutter.
- **provider** – Menyediakan `ApiClient` dan `AuthState` ke seluruh aplikasi.
- **json_serializable** dan **build_runner** – Generate kode serialisasi JSON.
- **GitHub Actions** – CI/CD dan build APK.

## Getting Started
### Prerequisites
Pastikan perangkat sudah memiliki:
1. Flutter SDK
2. Dart SDK
3. Code editor, seperti Visual Studio Code
4. Browser Google Chrome atau emulator untuk menjalankan aplikasi

### Installation
1. Clone repository ini:
git clone <URL_REPOSITORY>

2. Masuk ke direktori proyek:
cd myportofolio_mobile

3. Install dependencies:
flutter pub get

4. Jalankan aplikasi:
flutter run -d chrome

### Analyze Project
Untuk memeriksa kemungkinan error atau masalah pada kode, jalankan:
flutter analyze

## Project Structure
```text
myportofolio_mobile/
├── .github/workflows/main.yaml
├── android/
├── ios/
├── web/
├── lib/
│   ├── models/
│   │   ├── experience.dart
│   │   └── project.dart
│   ├── screens/
│   │   ├── experience_detail_screen.dart
│   │   ├── experience_form.dart
│   │   ├── experience_list_screen.dart
│   │   ├── login_screen.dart
│   │   ├── menu.dart
│   │   ├── project_detail_screen.dart
│   │   ├── project_form.dart
│   │   └── project_list_screen.dart
│   ├── services/
│   │   ├── api_client.dart
│   │   └── auth_state.dart
│   ├── widgets/
│   │   ├── auth_guard.dart
│   │   ├── left_drawer.dart
│   │   └── project_card.dart
│   ├── config.dart
│   └── main.dart
├── test/
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
└── README.md
```

## Development Progress
### Tutorial 8
- Membuat halaman utama menggunakan Flutter.
- Menampilkan informasi NPM, nama, dan kelas menggunakan InfoCard.
- Membuat menu menggunakan ItemHomepage dan ItemCard.
- Menambahkan ikon dan warna yang berbeda pada setiap menu.
- Menambahkan interaksi SnackBar saat menu ditekan.

### Tugas 7
- Menyesuaikan warna dan tampilan aplikasi dengan color palette.
- Menambahkan informasi profil mahasiswa.
- Menambahkan menu Lihat Proyek dan Tambah Proyek.
- Menambahkan menu Lihat Pengalaman dan Tambah Pengalaman.
- Menyesuaikan layout agar tidak mengalami overflow.
- Menambahkan interaksi SnackBar pada setiap ItemCard.
- Memperbarui dokumentasi dan AI disclosure.

### Tutorial 10 dan Tugas 9
- Menambahkan `TokenAuthentication` dan `django-cors-headers` di backend, serta endpoint login dan logout token.
- Membuat model `Project` dan `Experience` dengan `json_serializable`.
- Membuat `ApiClient` untuk GET dan POST ke API, dan `AuthState` untuk menyimpan token.
- Membuat halaman daftar dan detail untuk Proyek dan Pengalaman menggunakan `FutureBuilder` dan `RefreshIndicator`.
- Membuat halaman login dan `ensureLoggedIn` agar form tambah data hanya bisa dibuka setelah login.
- Mengubah form Pengalaman agar mengirim data ke API dengan token.
- Mengubah `started_at` pada model `Experience` dari `auto_now_add` menjadi `default=timezone.now` agar tanggal mulai bisa diisi dari form.
- Membuat workflow GitHub Actions untuk CI dan build APK.

## Refleksi Tugas
### Tugas 7
#### 1. Jelaskan bagaimana cara kerja `main.dart` dan bagaimana hubungan antara widget parent dan child dalam aplikasi Flutter yang kamu buat.

File `main.dart` merupakan file utama yang dijalankan ketika aplikasi Flutter dibuka. Di dalamnya terdapat fungsi `main()` yang menjalankan aplikasi melalui `runApp()`. Pada project ini, `MyApp` menjadi widget utama yang kemudian menampilkan halaman `MyHomePage`.

Dalam Flutter, tampilan aplikasi dibuat dari susunan widget yang saling berhubungan. Ada widget parent yang menampung widget lain sebagai child-nya. Contohnya, `MyApp` menampung `MaterialApp`, lalu `MaterialApp` menampilkan `MyHomePage`. Di dalam `MyHomePage` juga terdapat widget lain seperti `Scaffold`, `AppBar`, `InfoCard`, dan `ItemCard` yang digunakan untuk membentuk tampilan halaman.

#### 2. Sebutkan seluruh widget yang kamu gunakan dalam tugas ini dan jelaskan fungsinya.

Beberapa widget yang saya gunakan dalam project ini antara lain:

- `MaterialApp` untuk mengatur aplikasi secara keseluruhan.
- `Scaffold` untuk membuat struktur dasar halaman.
- `AppBar` untuk menampilkan bagian atas halaman.
- `Text` untuk menampilkan tulisan seperti NPM, nama, kelas, dan nama menu.
- `Container` untuk mengatur tampilan suatu elemen, seperti warna dan ukurannya.
- `Column` untuk menyusun widget secara vertikal.
- `Row` untuk menyusun widget secara horizontal.
- `GridView.count` untuk menyusun menu dalam bentuk grid.
- `Icon` untuk menampilkan ikon pada setiap menu.
- `Material` untuk mengatur tampilan elemen menggunakan Material Design.
- `InkWell` untuk membuat elemen bisa ditekan oleh pengguna.
- `SnackBar` untuk menampilkan pesan setelah pengguna menekan salah satu menu.
- `SingleChildScrollView` supaya halaman bisa digulir jika kontennya melebihi tinggi layar.
- `Padding` untuk memberikan jarak pada suatu widget.
- `SizedBox` untuk memberikan jarak atau mengatur ukuran elemen.

Selain itu, saya juga menggunakan custom widget seperti `InfoCard` dan `ItemCard` untuk membuat bagian tampilan yang bisa digunakan kembali tanpa harus menuliskan susunan widget yang sama berulang kali.

#### 3. Apa fungsi dari `MaterialApp` dan mengapa widget ini sering digunakan sebagai root widget?

`MaterialApp` digunakan untuk mengatur hal-hal dasar dalam aplikasi Flutter, seperti tema, navigasi, dan halaman yang pertama kali ditampilkan. Widget ini biasanya diletakkan di bagian paling atas karena menjadi tempat pengaturan utama bagi widget-widget lainnya. Jadi, widget lain yang ada di dalam aplikasi bisa mengikuti konfigurasi yang sudah diatur melalui `MaterialApp`.

#### 4. Apa perbedaan antara `StatelessWidget` dan `StatefulWidget`? Kapan sebaiknya menggunakan masing-masing widget?

Dari yang saya pahami, `StatelessWidget` digunakan untuk widget yang tampilannya tidak perlu berubah berdasarkan state internal. Contohnya seperti bagian informasi profil yang hanya menampilkan NPM, nama, dan kelas. Sementara itu, `StatefulWidget` digunakan ketika tampilan suatu widget perlu berubah mengikuti kondisi tertentu. Misalnya, ketika pengguna menekan tombol counter dan angka yang ditampilkan ikut berubah.

Pada project ini, saya menggunakan `StatelessWidget` untuk `MyHomePage`, `InfoCard`, dan `ItemCard` karena tampilan yang dibuat tidak membutuhkan perubahan state internal. Untuk interaksi tombol, saya hanya menggunakan `SnackBar` untuk menampilkan pesan ketika tombol ditekan.

#### 5. Apa yang dimaksud dengan `BuildContext` dan bagaimana penggunaannya dalam metode `build()`?

`BuildContext` merupakan sesuatu yang digunakan Flutter untuk mengetahui posisi suatu widget di dalam susunan widget yang ada. Dari yang saya pahami, `context` juga bisa digunakan untuk mengakses widget atau fitur lain yang berada di atasnya.

Pada project ini, saya menggunakan `context` ketika ingin menampilkan `SnackBar` melalui `ScaffoldMessenger.of(context)`. Jadi, ketika pengguna menekan salah satu menu, aplikasi menggunakan context tersebut untuk menemukan tempat yang sesuai untuk menampilkan pesan.

#### 6. Apa perbedaan antara hot reload dan hot restart dalam Flutter? Kapan sebaiknya menggunakan hot restart?

Hot reload digunakan untuk melihat perubahan kode tanpa harus menjalankan ulang aplikasi dari awal. Misalnya, ketika saya mengubah warna atau mengatur ulang ukuran widget, saya bisa menggunakan hot reload untuk langsung melihat hasil perubahannya. State aplikasi yang sedang berjalan umumnya tetap dipertahankan. Sedangkan hot restart akan menjalankan ulang aplikasi dari awal sehingga kondisi atau state sebelumnya akan di-reset. Hot restart bisa digunakan ketika perubahan yang dilakukan tidak cukup diterapkan dengan hot reload atau ketika ingin melihat aplikasi kembali dari kondisi awal.

Selama mengerjakan tugas ini, saya lebih sering menggunakan hot reload karena cukup membantu ketika sedang mencoba beberapa perubahan pada tampilan aplikasi.

#### AI Disclosure
Saya menggunakan ChatGPT saat mengalami kesulitan dalam memahami konsep Flutter atau mencari tahu penyebab error yang saya temui. ChatGPT juga saya gunakan untuk melihat beberapa alternatif cara penyelesaian, terutama dalam mengatur tampilan widget, mengatasi layout overflow, dan memahami penggunaan beberapa widget. Setelah itu, saya menyesuaikan dan menerapkan solusi tersebut pada project sesuai dengan kebutuhan saya.

### Tugas 8
#### 1. Jelaskan perbedaan antara `Navigator.push()`, `Navigator.pushReplacement()`, dan `Navigator.pop()`. Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi Home di drawer membawa pengguna kembali ke halaman utama.

`Navigator.push()` digunakan untuk membuka halaman baru tanpa menghapus halaman sebelumnya dari navigation stack. `Navigator.pushReplacement()` digunakan untuk membuka halaman baru sekaligus menggantikan halaman yang sedang dibuka. Sementara itu, `Navigator.pop()` digunakan untuk menutup halaman saat ini dan kembali ke halaman sebelumnya.

Pada project ini, saya menggunakan `Navigator.push()` untuk membuka halaman form Tambah Pengalaman dari kartu aksi maupun drawer. Untuk opsi Home di drawer, saya menggunakan `Navigator.pushReplacement()` agar halaman utama menggantikan halaman yang sedang dibuka.

#### 2. Bagaimana susunan Scaffold, AppBar, dan Drawer membantu menjaga struktur halaman tetap konsisten? Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.

`Scaffold` digunakan sebagai struktur dasar halaman yang menampung komponen seperti `AppBar`, `Drawer`, dan body. Dengan menggunakan susunan yang sama, tampilan halaman utama dan halaman form menjadi lebih konsisten. Contohnya, saya menggunakan `AppColors.oldCopper` sebagai warna AppBar pada halaman utama maupun halaman Tambah Pengalaman, sehingga keduanya memiliki tampilan yang seragam.

#### 3. Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan widget penggulir ketika ruang layar terbatas.

Saya menggunakan `Column` untuk menyusun input secara vertikal agar formulir lebih mudah dibaca dan diisi. `Padding` dan `SizedBox` digunakan untuk memberikan jarak antarinput supaya tampilannya tidak terlalu rapat. Sementara itu, `SingleChildScrollView` memungkinkan pengguna menggulir halaman ketika seluruh input tidak muat dalam satu layar, termasuk saat keyboard sedang ditampilkan.

#### 4. Apa peran GlobalKey<FormState>, validator, dan validate() saat tombol Simpan ditekan? Berikan satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan ketik saja belum cukup.

`GlobalKey<FormState>` digunakan untuk mengakses dan mengelola kondisi form. Setiap input memiliki `validator` untuk memeriksa apakah nilai yang dimasukkan sudah sesuai dengan ketentuan. Ketika tombol Simpan ditekan, `validate()` akan menjalankan seluruh validator pada form. Jika ada input yang tidak valid, proses penyimpanan tidak dilanjutkan dan pesan kesalahan ditampilkan pada kolom terkait. Contohnya, tanggal selesai akan ditolak jika tanggalnya sama dengan atau lebih awal daripada tanggal mulai. Penggunaan jenis input saja belum cukup karena pengguna masih bisa memasukkan nilai yang tidak sesuai dengan aturan, sehingga validasi tetap diperlukan.

#### AI Disclosure - Tugas 8
Saya menggunakan ChatGPT untuk membantu memahami instruksi tugas, menyusun struktur form pengalaman berdasarkan model Experience pada website portofolio, serta mencari alternatif implementasi navigasi, date picker, dan validasi input. Saya juga menggunakan ChatGPT untuk membantu memeriksa kemungkinan kesalahan pada kode. Setelah itu, saya menyesuaikan dan menerapkan kode pada project serta menguji alur navigasi dan validasi secara langsung.

### Tugas 9
#### 1. Mengapa kita menggunakan `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` alih-alih mengirim objek `Map<String, dynamic>` mentah langsung dari widget? Jelaskan satu bug yang dicegah atau dapat dicegah oleh pendekatan ini pada model bagianmu.

Dengan `@JsonSerializable(fieldRename: FieldRename.snake)`, nama field di Dart yang memakai camelCase seperti `endedAt` otomatis dipetakan ke kunci JSON di DRF yang memakai snake_case, yaitu `ended_at`. Jadi saya tidak perlu menulis nama kunci secara manual di setiap tempat. Sementara itu, `@JsonKey(includeToJson: false)` dipakai untuk field yang diisi oleh server, seperti `id`, `is_ongoing`, `category_display`, dan data star, supaya field tersebut tidak ikut terkirim ketika POST.

Kalau memakai `Map` mentah, kunci hanya berupa string sehingga typo tidak ketahuan oleh compiler. Contohnya di bagian Experience, kalau saya salah menulis `'endedAt'` padahal DRF mengharapkan `'ended_at'`, server tidak akan memberi error. Field itu hanya diabaikan, sehingga pengalaman yang sudah punya tanggal selesai tersimpan seolah masih berlangsung. Dengan model, kesalahan seperti ini dicegah karena nama field hanya ditulis sekali di class dan konversinya dibuat otomatis oleh generator.

#### 2. Mengapa `Future` yang diteruskan ke `FutureBuilder` harus diinisialisasi di dalam `initState()` alih-alih langsung di dalam `build()`, dan mengapa `ApiClient` sebaiknya melempar `ApiException` daripada mengembalikan `null` pada respons HTTP non-2xx?

Metode `build()` bisa dipanggil berkali-kali, misalnya ketika ada `setState`, layar diputar, atau tema berubah. Kalau `Future` dibuat di dalam `build()`, setiap build akan mengirim request HTTP baru, sehingga tampilan bisa berkedip kembali ke loading dan jaringan terpakai tanpa perlu. Dengan membuatnya di `initState()`, request hanya dikirim sekali ketika halaman dibuka. Kalau data perlu dimuat ulang, saya melakukannya secara eksplisit lewat `_reload()` pada tombol Retry atau pull-to-refresh. Kalau `ApiClient` mengembalikan `null` saat gagal, kita tidak tahu penyebabnya, apakah token tidak valid (401), data tidak sesuai (400), tidak punya izin (403), atau server bermasalah (500). Dengan `ApiException` yang membawa status code, UI bisa bereaksi berbeda. Misalnya pada 401 aplikasi menghapus sesi dan meminta login ulang, sedangkan pada error lain aplikasi menampilkan SnackBar. `FutureBuilder` juga bisa langsung menampilkan state error dengan tombol Retry lewat `snapshot.hasError`.

#### 3. Bandingkan `SessionAuthentication` milik Django dengan `TokenAuthentication` milik DRF. Mengapa `myportfolio_mobile` menggunakan `TokenAuthentication` sementara `SessionAuthentication` tetap diaktifkan pada backend Django?

`SessionAuthentication` menyimpan sesi login di server dan mengandalkan cookie yang dikelola otomatis oleh browser, ditambah token CSRF untuk request yang mengubah data. Ini cocok untuk website karena browser memang mengurus cookie sendiri. `TokenAuthentication` bekerja dengan cara klien mengirim header `Authorization: Token <key>` pada setiap request yang perlu login, tanpa cookie dan tanpa CSRF. Aplikasi mobile tidak punya mekanisme cookie seperti browser, jadi token lebih sederhana dipakai. Token juga mudah dicabut, yaitu lewat endpoint logout yang menghapus token tersebut. `SessionAuthentication` tetap diaktifkan karena website portofolio, Django Admin, dan Browsable API masih memakai sesi. Di `settings.py`, `TokenAuthentication` saya letakkan lebih dulu supaya request tanpa kredensial yang valid mendapat 401. Di views Experience saya juga menghapus `@authentication_classes([SessionAuthentication])` karena decorator itu menimpa pengaturan global sehingga token dari Flutter tidak dikenali.

#### 4. Jelaskan peran job `build` (`very_good_workflows`) dan `build_apk` dalam pipeline `.github/workflows/main.yaml` milikmu. Mengapa berkas `*.g.dart` dimasukkan ke `.gitignore` meskipun CI membutuhkannya?

Job `build` memakai workflow `flutter_package.yml` dari very_good_workflows. Di balik layar, workflow ini menjalankan perintah setup (di sini `dart run build_runner build`), menginstal dependencies dengan `flutter pub get`, memeriksa format kode dengan `dart format`, menjalankan analisis statis dengan `flutter analyze`, menjalankan test beserta coverage, lalu memeriksa apakah coverage memenuhi `min_coverage`. Job `build_apk` memakai `needs: build`, jadi hanya berjalan kalau `build` sudah lulus. Job ini membuat APK release dan mengunggahnya sebagai artefak `app-release-apk`.

File `*.g.dart` dimasukkan ke `.gitignore` karena merupakan hasil generate yang bisa dibuat ulang kapan saja dari class model. Kalau di-commit, riwayat Git jadi penuh perubahan otomatis, bisa menimbulkan konflik, dan bisa tidak sinkron dengan model aslinya. CI tetap bisa menganalisis dan membangun aplikasi karena menjalankan `build_runner` lebih dulu, baik lewat `setup` di job `build` maupun langkah tersendiri di job `build_apk`.

#### AI Disclosure - Tugas 9
Selama mengerjakan tugas ini, saya menggunakan bantuan AI ChatGPT ketika mengalami kesulitan dalam memahami beberapa bagian integrasi backend dan autentikasi pada Flutter. AI saya gunakan untuk mencari alternatif penyelesaian dan membantu memahami error yang muncul selama pengerjaan. Setelah itu, saya menyesuaikan solusi yang digunakan dengan kode dan kebutuhan project saya sendiri, kemudian mencoba dan memastikan fitur yang dibuat dapat berjalan sesuai dengan instruksi tugas.