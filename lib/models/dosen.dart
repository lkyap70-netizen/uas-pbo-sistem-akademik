import 'civitas.dart';
import '../exceptions/data_tidak_valid_exception.dart';

class Dosen extends Civitas {
  String _bidangKeahlian;
  int _jumlahSksMengajar;

  Dosen(
    String nama,
    String nip,
    double biayaAdministrasi,
    this._bidangKeahlian,
    int jumlahSksMengajar,
  )   : _jumlahSksMengajar = jumlahSksMengajar,
        super(nama, nip, biayaAdministrasi) {
    if (_bidangKeahlian.trim().isEmpty) {
      throw DataTidakValidException('Bidang keahlian tidak boleh kosong');
    }
    if (_jumlahSksMengajar < 0) {
      throw DataTidakValidException('Jumlah SKS mengajar tidak boleh negatif');
    }
  }

  String get bidangKeahlian => _bidangKeahlian;
  int get jumlahSksMengajar => _jumlahSksMengajar;

  set bidangKeahlian(String value) {
    if (value.trim().isEmpty) {
      throw DataTidakValidException('Bidang keahlian tidak boleh kosong');
    }
    _bidangKeahlian = value;
  }

  set jumlahSksMengajar(int value) {
    if (value < 0) {
      throw DataTidakValidException('Jumlah SKS mengajar tidak boleh negatif');
    }
    _jumlahSksMengajar = value;
  }

  @override
  void tampilkanInfo() {
    print(
      'Dosen | NIP: $id | Nama: $nama | Bidang: $_bidangKeahlian | '
      'SKS Mengajar: $_jumlahSksMengajar | Biaya Administrasi: Rp$biayaAdministrasi',
    );
  }
}
