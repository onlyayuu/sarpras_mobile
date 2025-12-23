class Item {
  int idItem;
  String namaItem;
  String? lokasi;
  String? deskripsi;
  String? foto; // String path atau URL
  DateTime? createdAt;
  DateTime? updatedAt;

  Item({
    required this.idItem,
    required this.namaItem,
    this.lokasi,
    this.deskripsi,
    this.foto,
    this.createdAt,
    this.updatedAt,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      idItem: json['id_item'] ?? json['id'] ?? json['idItem'] ?? 0,
      namaItem: json['nama_item'] ?? json['nama'] ?? json['namaItem'] ?? '',
      lokasi: json['lokasi'],
      deskripsi: json['deskripsi'],
      foto: json['foto'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_item': idItem,
      'nama_item': namaItem,
      'lokasi': lokasi,
      'deskripsi': deskripsi,
      'foto': foto,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}