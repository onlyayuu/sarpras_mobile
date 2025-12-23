class Lokasi {
  int idLokasi;
  String namaLokasi;

  Lokasi({
    required this.idLokasi,
    required this.namaLokasi,
  });

  factory Lokasi.fromJson(Map<String, dynamic> json) {
    return Lokasi(
      idLokasi: json['id_lokasi'] ?? json['id'] ?? json['idLokasi'] ?? 0,
      namaLokasi: json['nama_lokasi'] ?? json['nama'] ?? json['namaLokasi'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_lokasi': idLokasi,
      'nama_lokasi': namaLokasi,
    };
  }
}