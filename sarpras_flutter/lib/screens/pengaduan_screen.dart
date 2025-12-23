import 'package:flutter/material.dart';
import '../services/pengaduan_service.dart';
import '../models/item_model.dart';
import '../models/lokasi_model.dart';

class PengaduanScreen extends StatefulWidget {
  @override
  _PengaduanScreenState createState() => _PengaduanScreenState();
}

class _PengaduanScreenState extends State<PengaduanScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _namaPengaduanController = TextEditingController();
  final _deskripsiController = TextEditingController();

  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _bounceAnimation;

  // Data dari API
  List<Lokasi> _lokasiList = [];
  List<Item> _itemList = [];
  Lokasi? _selectedLokasi;
  Item? _selectedItem;
  bool _isLoading = false;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1000),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _bounceAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.bounceOut),
    );

    _animationController.forward();
    _loadDropdownData();
  }

  Future<void> _loadDropdownData() async {
    setState(() => _isLoading = true);

    final result = await PengaduanService.getDropdown();

    if (result['success'] == true) {
      setState(() {
        _lokasiList = result['lokasi'] as List<Lokasi>;
        _itemList = result['items'] as List<Item>;
        if (_lokasiList.isNotEmpty) _selectedLokasi = _lokasiList[0];
        if (_itemList.isNotEmpty) _selectedItem = _itemList[0];
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
      _showErrorDialog('Gagal memuat data lokasi dan barang');
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _namaPengaduanController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  void _submitPengaduan() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedLokasi == null) {
        _showErrorDialog('Pilih lokasi terlebih dahulu');
        return;
      }

      setState(() => _isSubmitting = true);

      final result = await PengaduanService.createPengaduan(
        namaPengaduan: _namaPengaduanController.text,
        lokasi: _selectedLokasi!.namaLokasi,
        deskripsi: _deskripsiController.text,
        idItem: _selectedItem?.idItem,
      );

      setState(() => _isSubmitting = false);

      if (result['success'] == true) {
        await _showSuccessDialog(result['id_pengaduan']);

        // Clear form
        _namaPengaduanController.clear();
        _deskripsiController.clear();
        setState(() {
          _selectedLokasi = _lokasiList.isNotEmpty ? _lokasiList[0] : null;
          _selectedItem = _itemList.isNotEmpty ? _itemList[0] : null;
        });
      } else {
        _showErrorDialog(result['message'] ?? 'Gagal membuat pengaduan');
      }
    }
  }

  Future<void> _showSuccessDialog(int? idPengaduan) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => ScaleTransition(
        scale: _scaleAnimation,
        child: AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '🎉',
                    style: TextStyle(fontSize: 50),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Pengaduan Berhasil! 🎊',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              SizedBox(height: 10),
              if (idPengaduan != null)
                Text(
                  'ID Pengaduan: #$idPengaduan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              SizedBox(height: 10),
              Text(
                'Pengaduan sudah dikirim ke tim sarpras.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context); // Kembali ke home
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                ),
                child: Text(
                  'Oke, Terima Kasih!',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE8F5E9),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.green.withOpacity(0.2),
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.green[100],
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  '🔧',
                                  style: TextStyle(fontSize: 30),
                                ),
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Lapor Kerusakan',
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green[800],
                                    ),
                                  ),
                                  Text(
                                    'Bantu kami menjaga sarpras sekolah!',
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 30),

                    // Nama Pengaduan
                    _buildInputField(
                      label: 'Judul Pengaduan 🎯',
                      hintText: 'Contoh: Kursi Rusak, Lampu Mati, dll',
                      controller: _namaPengaduanController,
                      icon: '📝',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Judul pengaduan harus diisi';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),

                    // Lokasi Dropdown
                    _buildLokasiDropdown(),
                    SizedBox(height: 20),

                    // Item Dropdown
                    _buildItemDropdown(),
                    SizedBox(height: 20),

                    // Deskripsi
                    _buildInputField(
                      label: 'Deskripsi Kerusakan 📖',
                      hintText: 'Ceritakan detail kerusakan yang terjadi...',
                      controller: _deskripsiController,
                      icon: '📋',
                      maxLines: 4,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Deskripsi kerusakan harus diisi';
                        }
                        if (value.length < 10) {
                          return 'Ceritakan lebih detail ya (minimal 10 karakter)';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    Text(
                      '💡 Tips: Jelaskan sejelas mungkin agar tim sarpras bisa memperbaiki dengan tepat!',
                      style: TextStyle(
                        color: Colors.orange[700],
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    SizedBox(height: 30),

                    // Submit Button
                    ScaleTransition(
                      scale: _isSubmitting ? _bounceAnimation : _scaleAnimation,
                      child: ElevatedButton(
                        onPressed: _isSubmitting ? null : _submitPengaduan,
                        child: _isSubmitting
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    'MENGIRIM...',
                                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text('🚀'),
                                  SizedBox(width: 10),
                                  Text(
                                    'KIRIM LAPORAN',
                                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          minimumSize: Size(double.infinity, 55),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 5,
                        ),
                      ),
                    ),
                    SizedBox(height: 15),

                    // Cancel Button
                    OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('👈'),
                          SizedBox(width: 10),
                          Text(
                            'KEMBALI',
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      style: OutlinedButton.styleFrom(
                        minimumSize: Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        side: BorderSide(color: Colors.green),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Loading overlay
            if (_isLoading)
              Container(
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required String hintText,
    required TextEditingController controller,
    required String icon,
    required String? Function(String?) validator,
    int maxLines = 1,
  }) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(icon),
              SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: TextFormField(
              controller: controller,
              maxLines: maxLines,
              decoration: InputDecoration(
                hintText: hintText,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              ),
              validator: validator,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLokasiDropdown() {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('📍'),
              SizedBox(width: 5),
              Text(
                'Lokasi Kerusakan 🏫',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<Lokasi>(
                  value: _selectedLokasi,
                  isExpanded: true,
                  icon: Icon(Icons.arrow_drop_down, color: Colors.green),
                  hint: _lokasiList.isEmpty
                      ? Text('Memuat data...')
                      : Text('Pilih Lokasi'),
                  items: _lokasiList.map((Lokasi lokasi) {
                    return DropdownMenuItem<Lokasi>(
                      value: lokasi,
                      child: Text(
                        '🏫 ${lokasi.namaLokasi}',
                        style: TextStyle(fontSize: 14),
                      ),
                    );
                  }).toList(),
                  onChanged: (Lokasi? newValue) {
                    setState(() {
                      _selectedLokasi = newValue;
                    });
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemDropdown() {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('🔍'),
              SizedBox(width: 5),
              Text(
                'Barang yang Rusak 🪑',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<Item>(
                  value: _selectedItem,
                  isExpanded: true,
                  icon: Icon(Icons.arrow_drop_down, color: Colors.green),
                  hint: _itemList.isEmpty
                      ? Text('Memuat data...')
                      : Text('Pilih Barang'),
                  items: _itemList.map((Item item) {
                    String emoji = _getItemEmoji(item.namaItem);
                    return DropdownMenuItem<Item>(
                      value: item,
                      child: Text(
                        '$emoji ${item.namaItem}',
                        style: TextStyle(fontSize: 14),
                      ),
                    );
                  }).toList(),
                  onChanged: (Item? newValue) {
                    setState(() {
                      _selectedItem = newValue;
                    });
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getItemEmoji(String itemName) {
    if (itemName.toLowerCase().contains('kursi')) return '🪑';
    if (itemName.toLowerCase().contains('meja')) return '📦';
    if (itemName.toLowerCase().contains('papan')) return '📝';
    if (itemName.toLowerCase().contains('proyektor')) return '📽️';
    if (itemName.toLowerCase().contains('ac')) return '❄️';
    if (itemName.toLowerCase().contains('lampu')) return '💡';
    if (itemName.toLowerCase().contains('kipas')) return '🌀';
    if (itemName.toLowerCase().contains('lemari')) return '🗄️';
    if (itemName.toLowerCase().contains('komputer')) return '💻';
    if (itemName.toLowerCase().contains('printer')) return '🖨️';
    if (itemName.toLowerCase().contains('pintu')) return '🚪';
    if (itemName.toLowerCase().contains('jendela')) return '🪟';
    return '🔧';
  }
}