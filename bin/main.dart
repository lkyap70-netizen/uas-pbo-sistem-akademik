import 'dart:io';
import '../lib/models/mahasiswa.dart';
import '../lib/models/dosen.dart';
import '../lib/controllers/manager.dart';
import '../lib/exceptions/data_tidak_valid_exception.dart';

final Manager manager = Manager();

void main() async {
  print('==========================================');
  print(' SISTEM AKADEMIK');
  print(' Universitas Islam Nahdlatul Ulama (UNISNU) Jepara');
  print('==========================================');

  // Data contoh awal, supaya menu bisa langsung dicoba
  _isiDataContoh();

  bool jalan = true;
  while (jalan) {
    _tampilkanMenu();
    stdout.write('Pilih menu: ');
    String? pilihan = stdin.readLineSync();

    try {
      switch (pilihan) {
        case '1':
          _tambahData();
          break;
        case '2':
          _lihatSemuaData();
          break;
        case '3':
          _cariData();
          break;
        case '4':
          _hitungTotal();
          break;
        case '5':
          await manager.simpanData();
          break;
        case '6':
          jalan = false;
          print('Terima kasih. Program selesai.');
          break;
        default:
          print('Pilihan tidak valid, silakan coba lagi.');
      }
    } on DataTidakValidException catch (e) {
      print(e);
    } on FormatException {
      print('Error: input angka tidak valid.');
    } catch (e) {
      print('Terjadi kesalahan: $e');
    }
  }
}

void _tampilkanMenu() {
  print('\n===== MENU SISTEM AKADEMIK UNISNU JEPARA =====');
  print('1. Tambah Data');
  print('2. Lihat Semua Data');
  print('3. Cari Data');
  print('4. Hitung Total');
  print('5. Simpan Data');
  print('6. Keluar');
}

void _tambahData() {
  stdout.write('Tambah data (1) Mahasiswa atau (2) Dosen? ');
  String? tipe = stdin.readLineSync();

  stdout.write('Nama: ');
  String nama = stdin.readLineSync() ?? '';

  if (tipe == '1') {
    stdout.write('NIM: ');
    String nim = stdin.readLineSync() ?? '';

    stdout.write('Jurusan: ');
    String jurusan = stdin.readLineSync() ?? '';

    stdout.write('IPK (0.0 - 4.0): ');
    double ipk = double.parse(stdin.readLineSync() ?? '0');

    stdout.write('Biaya Administrasi: ');
    double biaya = double.parse(stdin.readLineSync() ?? '0');

    manager.tambah(Mahasiswa(nama, nim, biaya, jurusan, ipk));
    print('Data mahasiswa berhasil ditambahkan.');
  } else if (tipe == '2') {
    stdout.write('NIP: ');
    String nip = stdin.readLineSync() ?? '';

    stdout.write('Bidang Keahlian: ');
    String bidang = stdin.readLineSync() ?? '';

    stdout.write('Jumlah SKS Mengajar: ');
    int sks = int.parse(stdin.readLineSync() ?? '0');

    stdout.write('Biaya Administrasi: ');
    double biaya = double.parse(stdin.readLineSync() ?? '0');

    manager.tambah(Dosen(nama, nip, biaya, bidang, sks));
    print('Data dosen berhasil ditambahkan.');
  } else {
    print('Tipe tidak dikenali. Data tidak ditambahkan.');
  }
}

void _lihatSemuaData() {
  print('\n--- Daftar Seluruh Civitas Akademika ---');
  manager.tampilkanSemua();
  print('Jumlah Mahasiswa: ${manager.jumlahMahasiswa}');
  print('Jumlah Dosen    : ${manager.jumlahDosen}');
  print('Jurusan Terdaftar: ${manager.daftarJurusan}');
}

void _cariData() {
  stdout.write('Masukkan kata kunci (nama/id): ');
  String keyword = stdin.readLineSync() ?? '';
  manager.cari(keyword);
}

void _hitungTotal() {
  double total = manager.hitungTotalBiayaAdministrasi();
  print('Total Biaya Administrasi Seluruh Civitas: Rp$total');
  print('Ada mahasiswa berprestasi (IPK >= 3.5)? '
      '${manager.adaMahasiswaBerprestasi() ? "Ya" : "Tidak"}');
  print('Semua dosen sudah mengajar minimal 1 SKS? '
      '${manager.semuaDosenMengajar() ? "Ya" : "Tidak"}');
}

void _isiDataContoh() {
  try {
    // Prodi & fakultas mengikuti struktur akademik UNISNU Jepara
    manager.tambah(Mahasiswa(
        'Andi Saputra', '211230001', 500000, 'Teknik Informatika (Fakultas Sains dan Teknologi)', 3.75));
    manager.tambah(Mahasiswa(
        'Budi Santoso', '211240002', 500000, 'Manajemen (Fakultas Ekonomi dan Bisnis)', 3.20));
    manager.tambah(Mahasiswa(
        'Citra Dewi', '211250003', 500000, 'Hukum Keluarga Islam (Fakultas Syari\'ah dan Hukum)', 3.60));
    manager.tambah(Dosen(
        'Dr. Siti Aminah, M.Kom.', 'D0011978', 750000, 'Rekayasa Perangkat Lunak', 6));
    manager.tambah(Dosen(
        'Ahmad Fauzi, S.E., M.M.', 'D0022001', 750000, 'Manajemen Pemasaran', 8));
  } on DataTidakValidException catch (e) {
    print('Gagal mengisi data contoh: $e');
  }
}
