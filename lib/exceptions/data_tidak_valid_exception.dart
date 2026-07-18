/// Custom exception untuk menangani data yang tidak valid
/// (misalnya field kosong, nilai negatif, atau IPK di luar rentang).
class DataTidakValidException implements Exception {
  final String pesan;
  DataTidakValidException(this.pesan);

  @override
  String toString() => 'DataTidakValidException: $pesan';
}
