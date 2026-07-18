import 'civitas.dart';
import '../exceptions/data_tidak_valid_exception.dart';

class Mahasiswa extends Civitas {
  String _jurusan;
  double _ipk;

  Mahasiswa(
    String nama,
    String nim,
    double biayaAdministrasi,
    this._jurusan,
    double ipk,
  )   : _ipk = ipk,
        super(nama, nim, biayaAdministrasi) {
    if (_jurusan.trim().isEmpty) {
      throw DataTidakValidException('Jurusan tidak boleh kosong');
    }
    if (_ipk < 0 || _ipk > 4) {
      throw DataTidakValidException('IPK harus berada di antara 0.0 - 4.0');
    }
  }

  String get jurusan => _jurusan;
  double get ipk => _ipk;

  set jurusan(String value) {
    if (value.trim().isEmpty) {
      throw DataTidakValidException('Jurusan tidak boleh kosong');
    }
    _jurusan = value;
  }

  set ipk(double value) {
    if (value < 0 || value > 4) {
      throw DataTidakValidException('IPK harus berada di antara 0.0 - 4.0');
    }
    _ipk = value;
  }

  @override
  void tampilkanInfo() {
    print(
      'Mahasiswa | NIM: $id | Nama: $nama | Jurusan: $_jurusan | '
      'IPK: $_ipk | Biaya Administrasi: Rp$biayaAdministrasi',
    );
  }
}
