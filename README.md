# UAS Pemrograman Berorientasi Objek (Dart)
## Sistem Akademik Universitas Islam Nahdlatul Ulama (UNISNU) Jepara

## Identitas
- Nama: LUCKY ARDIANSYAH PUTRA
- NIM: 251240001590

## Tema Aplikasi
Sistem Akademik UNISNU Jepara — aplikasi CLI sederhana untuk mengelola
data civitas akademika (Mahasiswa dan Dosen) di lingkungan Universitas
Islam Nahdlatul Ulama (UNISNU) Jepara, menggunakan konsep Pemrograman
Berorientasi Objek pada Dart. Data contoh pada program menggunakan
nama program studi dan fakultas yang mengacu pada struktur akademik
UNISNU Jepara (mis. Fakultas Sains dan Teknologi, Fakultas Ekonomi dan
Bisnis, Fakultas Syari'ah dan Hukum, dst).

## Konsep OOP yang Diterapkan
- **Class & Object**: `Civitas`, `Mahasiswa`, `Dosen`
- **Encapsulation**: field private (`_nama`, `_id`, `_biayaAdministrasi`,
  dst) dengan getter/setter dan validasi (contoh: IPK harus 0.0–4.0,
  biaya administrasi tidak boleh negatif, nama/jurusan tidak boleh
  kosong)
- **Inheritance**: `Civitas` (abstract, class induk) diturunkan menjadi
  `Mahasiswa` dan `Dosen`
- **Polymorphism**: method `tampilkanInfo()` di-override di tiap class
  turunan, disimpan bersama dalam `List<Civitas>`
- **Collection**: `List<Civitas>`, `Map<String, Civitas>` (index by id),
  `Set<String>` (daftar jurusan unik)
- **Higher Order Function**: `.where()`, `.map()`, `.fold()`, `.any()`,
  `.every()` pada `Manager`
- **Exception**: `DataTidakValidException` (custom exception) +
  try-catch pada input dan proses data
- **Async/Await**: `simpanData()` mensimulasikan proses penyimpanan
  dengan `Future.delayed`

## Struktur Folder
```
project_uas/
├── bin/
│   └── main.dart
├── lib/
│   ├── models/
│   │   ├── civitas.dart      (class induk/abstract)
│   │   ├── mahasiswa.dart    (turunan)
│   │   └── dosen.dart        (turunan)
│   ├── controllers/
│   │   └── manager.dart
│   └── exceptions/
│       └── data_tidak_valid_exception.dart
├── pubspec.yaml
└── README.md
```

## Fitur Program
```
===== MENU SISTEM AKADEMIK UNISNU JEPARA =====
1. Tambah Data
2. Lihat Semua Data
3. Cari Data
4. Hitung Total
5. Simpan Data
6. Keluar
```
- **Tambah Data**: menambahkan data Mahasiswa atau Dosen
- **Lihat Semua Data**: menampilkan seluruh data beserta ringkasan
  jumlah mahasiswa/dosen dan daftar jurusan
- **Cari Data**: mencari berdasarkan nama atau id (NIM/NIP)
- **Hitung Total**: menghitung total biaya administrasi seluruh
  civitas, serta pengecekan mahasiswa berprestasi dan status mengajar
  dosen
- **Simpan Data**: mensimulasikan penyimpanan data secara asynchronous
- **Keluar**: keluar dari program

## Cara Menjalankan Program
1. Pastikan Dart SDK sudah terinstal (`dart --version`)
2. Masuk ke folder project:
   ```
   cd project_uas
   ```
3. Jalankan program:
   ```
   dart run bin/main.dart
   ```
4. Ikuti menu yang tampil di terminal.
