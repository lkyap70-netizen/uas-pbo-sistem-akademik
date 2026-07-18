import '../exceptions/data_tidak_valid_exception.dart';

/// Class induk (abstract) untuk seluruh civitas akademika.
/// Diturunkan oleh: Mahasiswa dan Dosen.
abstract class Civitas {
  String _nama;
  String _id;
  double _biayaAdministrasi;

  Civitas(this._nama, this._id, this._biayaAdministrasi) {
    if (_nama.trim().isEmpty) {
      throw DataTidakValidException('Nama tidak boleh kosong');
    }
    if (_id.trim().isEmpty) {
      throw DataTidakValidException('ID tidak boleh kosong');
    }
    if (_biayaAdministrasi < 0) {
      throw DataTidakValidException('Biaya administrasi tidak boleh negatif');
    }
  }

  // Getter (Encapsulation)
  String get nama => _nama;
  String get id => _id;
  double get biayaAdministrasi => _biayaAdministrasi;

  // Setter dengan validasi (Encapsulation)
  set nama(String value) {
    if (value.trim().isEmpty) {
      throw DataTidakValidException('Nama tidak boleh kosong');
    }
    _nama = value;
  }

  set biayaAdministrasi(double value) {
    if (value < 0) {
      throw DataTidakValidException('Biaya administrasi tidak boleh negatif');
    }
    _biayaAdministrasi = value;
  }

  /// Method yang wajib di-override oleh setiap turunan (Polymorphism).
  void tampilkanInfo();
}
