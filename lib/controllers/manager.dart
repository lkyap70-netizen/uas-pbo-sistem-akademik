import '../models/civitas.dart';
import '../models/mahasiswa.dart';
import '../models/dosen.dart';
import '../exceptions/data_tidak_valid_exception.dart';

/// Mengelola seluruh data civitas akademika (Mahasiswa & Dosen).
class Manager {
  // Collection #1: List -> menyimpan seluruh objek (Polymorphism: List<Civitas>)
  final List<Civitas> _daftarCivitas = [];

  // Collection #2: Map -> index cepat berdasarkan id (nim/nip)
  final Map<String, Civitas> _indexById = {};

  // Collection #3: Set -> menyimpan daftar jurusan unik dari mahasiswa
  final Set<String> _daftarJurusan = {};

  void tambah(Civitas civitas) {
    if (_indexById.containsKey(civitas.id)) {
      throw DataTidakValidException('ID ${civitas.id} sudah terdaftar');
    }
    _daftarCivitas.add(civitas);
    _indexById[civitas.id] = civitas;
    if (civitas is Mahasiswa) {
      _daftarJurusan.add(civitas.jurusan);
    }
  }

  void tampilkanSemua() {
    if (_daftarCivitas.isEmpty) {
      print('Belum ada data.');
      return;
    }
    for (var civitas in _daftarCivitas) {
      civitas.tampilkanInfo();
    }
  }

  /// Higher Order Function: where()
  void cari(String keyword) {
    var hasil = _daftarCivitas.where(
      (c) => c.nama.toLowerCase().contains(keyword.toLowerCase()) ||
          c.id.toLowerCase().contains(keyword.toLowerCase()),
    );

    if (hasil.isEmpty) {
      print('Data dengan kata kunci "$keyword" tidak ditemukan.');
      return;
    }
    for (var civitas in hasil) {
      civitas.tampilkanInfo();
    }
  }

  /// Higher Order Function: fold()
  double hitungTotalBiayaAdministrasi() {
    return _daftarCivitas.fold(
      0.0,
      (total, civitas) => total + civitas.biayaAdministrasi,
    );
  }

  /// Higher Order Function: map()
  List<String> daftarNama() {
    return _daftarCivitas.map((c) => c.nama).toList();
  }

  /// Higher Order Function: any()
  bool adaMahasiswaBerprestasi() {
    return _daftarCivitas
        .whereType<Mahasiswa>()
        .any((m) => m.ipk >= 3.5);
  }

  /// Higher Order Function: every()
  bool semuaDosenMengajar() {
    var daftarDosen = _daftarCivitas.whereType<Dosen>();
    if (daftarDosen.isEmpty) return false;
    return daftarDosen.every((d) => d.jumlahSksMengajar > 0);
  }

  int get jumlahMahasiswa => _daftarCivitas.whereType<Mahasiswa>().length;
  int get jumlahDosen => _daftarCivitas.whereType<Dosen>().length;
  Set<String> get daftarJurusan => _daftarJurusan;

  /// Simulasi penyimpanan data secara asynchronous.
  Future<void> simpanData() async {
    print('Menyimpan data...');
    await Future.delayed(Duration(seconds: 2));
    print('Data berhasil disimpan.');
  }
}
