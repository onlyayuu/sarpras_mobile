class DropdownItem {
  int id;
  String nama;

  DropdownItem({
    required this.id,
    required this.nama,
  });

  factory DropdownItem.fromJson(Map<String, dynamic> json) {
    return DropdownItem(
      id: json['id'] ?? 0,
      nama: json['nama'] ?? '',
    );
  }
}