class Pengaduan {
  int idPengaduan;
  String namaPengaduan;
  String deskripsi;
  String lokasi;
  String? foto;
  String status;
  int idUser;
  int? idPetugas;
  int? idItem;
  DateTime tglPengajuan;
  DateTime? tglSelesai;
  String? saranPetugas;
  DateTime createdAt;
  DateTime updatedAt;

  Pengaduan({
    required this.idPengaduan,
    required this.namaPengaduan,
    required this.deskripsi,
    required this.lokasi,
    this.foto,
    required this.status,
    required this.idUser,
    this.idPetugas,
    this.idItem,
    required this.tglPengajuan,
    this.tglSelesai,
    this.saranPetugas,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Pengaduan.fromJson(Map<String, dynamic> json) {
    return Pengaduan(
      idPengaduan: json['id_pengaduan'] ?? json['idPengaduan'] ?? 0,
      namaPengaduan: json['nama_pengaduan'] ?? json['namaPengaduan'] ?? '',
      deskripsi: json['deskripsi'] ?? '',
      lokasi: json['lokasi'] ?? '',
      foto: json['foto'],
      status: json['status'] ?? 'Diajukan',
      idUser: json['id_user'] ?? json['idUser'] ?? 0,
      idPetugas: json['id_petugas'] ?? json['idPetugas'],
      idItem: json['id_item'] ?? json['idItem'],
      tglPengajuan: json['tgl_pengajuan'] != null
          ? DateTime.parse(json['tgl_pengajuan'])
          : DateTime.now(),
      tglSelesai: json['tgl_selesai'] != null
          ? DateTime.parse(json['tgl_selesai'])
          : null,
      saranPetugas: json['saran_petugas'] ?? json['saranPetugas'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_pengaduan': idPengaduan,
      'nama_pengaduan': namaPengaduan,
      'deskripsi': deskripsi,
      'lokasi': lokasi,
      'foto': foto,
      'status': status,
      'id_user': idUser,
      'id_petugas': idPetugas,
      'id_item': idItem,
      'tgl_pengajuan': tglPengajuan.toIso8601String().split('T')[0],
      'tgl_selesai': tglSelesai?.toIso8601String().split('T')[0],
      'saran_petugas': saranPetugas,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  // Helper methods
  bool get isDiajukan => status == 'Diajukan';
  bool get isDisetujui => status == 'Disetujui';
  bool get isDitolak => status == 'Ditolak';
  bool get isDiproses => status == 'Diproses';
  bool get isSelesai => status == 'Selesai';

  String get statusText {
    switch (status) {
      case 'Diajukan': return 'Menunggu';
      case 'Disetujui': return 'Disetujui';
      case 'Ditolak': return 'Ditolak';
      case 'Diproses': return 'Diproses';
      case 'Selesai': return 'Selesai';
      default: return status;
    }
  }

  // Color berdasarkan status
  String get statusColor {
    switch (status) {
      case 'Diajukan': return '#FFA500'; // Orange
      case 'Disetujui': return '#2196F3'; // Blue
      case 'Ditolak': return '#F44336'; // Red
      case 'Diproses': return '#9C27B0'; // Purple
      case 'Selesai': return '#4CAF50'; // Green
      default: return '#9E9E9E'; // Grey
    }
  }
}