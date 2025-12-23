class User {
  int idUser;
  String username;
  String namaPengguna;
  String? email;
  String role;
  String? fotoProfil;
  String? rememberToken;

  User({
    required this.idUser,
    required this.username,
    required this.namaPengguna,
    this.email,
    required this.role,
    this.fotoProfil,
    this.rememberToken,
  });

  // Factory constructor dari JSON API response
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      idUser: json['id_user'] ?? json['idUser'] ?? 0,
      username: json['username'] ?? '',
      namaPengguna: json['nama_pengguna'] ?? json['namaPengguna'] ?? '',
      email: json['email'],
      role: json['role'] ?? 'siswa',
      fotoProfil: json['foto_profil'] ?? json['fotoProfil'],
      rememberToken: json['remember_token'] ?? json['rememberToken'],
    );
  }

  // Convert ke JSON untuk API request
  Map<String, dynamic> toJson() {
    return {
      'id_user': idUser,
      'username': username,
      'nama_pengguna': namaPengguna,
      'email': email,
      'role': role,
      'foto_profil': fotoProfil,
      'remember_token': rememberToken,
    };
  }

  // Untuk display di UI
  String get displayName => namaPengguna.isNotEmpty ? namaPengguna : username;

  bool get isAdmin => role == 'admin';
  bool get isPetugas => role == 'petugas';
  bool get isSiswa => role == 'siswa';
}