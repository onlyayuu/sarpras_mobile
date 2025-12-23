import 'package:flutter/material.dart';

class EdukasiScreen extends StatefulWidget {
  @override
  _EdukasiScreenState createState() => _EdukasiScreenState();
}

class _EdukasiScreenState extends State<EdukasiScreen> {
  // Daftar konten edukasi
  final List<Map<String, dynamic>> _edukasiItems = [
    {
      'image': 'assets/images/perawatan_kursi.jpg',
      'title': 'Cara Merawat Kursi 🪑',
      'description': 'Jangan berdiri di atas kursi, bersihkan secara rutin dari debu, dan hindari menarik kursi dengan kasar. Kursi yang dirawat dengan baik bisa bertahan lebih lama!',
      'tips': [
        '💺 Bersihkan dengan kain lembut',
        '🚫 Jangan berdiri di kursi',
        '🔧 Periksa sekrup secara berkala'
      ],
      'color': Color(0xFFFFEBEE),
    },
    {
      'image': 'assets/images/perawatan_meja.jpg',
      'title': 'Tips Merawat Meja 📦',
      'description': 'Hindari menaruh benda panas langsung di atas meja, jangan mencoret-coret permukaan meja, dan selalu lap meja setelah digunakan.',
      'tips': [
        '🔥 Hindari benda panas',
        '✏️ Jangan coret-coret',
        '🧽 Lap setelah digunakan'
      ],
      'color': Color(0xFFE8F5E9),
    },
    {
      'image': 'assets/images/perawatan_komputer.jpg',
      'title': 'Merawat Perangkat Komputer 💻',
      'description': 'Matikan komputer dengan benar, bersihkan keyboard dari debu, hindari makanan dan minuman di dekat komputer, dan update software secara berkala.',
      'tips': [
        '🖥️ Matikan dengan shutdown',
        '⌨️ Bersihkan keyboard',
        '🚫 Jangan makan di dekat komputer'
      ],
      'color': Color(0xFFE3F2FD),
    },
    {
      'image': 'assets/images/perawatan_buku.jpg',
      'title': 'Merawat Buku dan Perpustakaan 📚',
      'description': 'Simpan buku di tempat kering, jangan melipat halaman buku, gunakan pembatas buku yang tepat, dan kembalikan buku ke rak setelah membaca.',
      'tips': [
        '📖 Simpan di tempat kering',
        '🔖 Gunakan pembatas buku',
        '📚 Kembalikan ke rak semula'
      ],
      'color': Color(0xFFFFF8E1),
    },
    {
      'image': 'assets/images/perawatan_lab.jpg',
      'title': 'Etika di Laboratorium 🔬',
      'description': 'Pakai alat pelindung diri, ikuti petunjuk penggunaan alat, bersihkan alat setelah digunakan, dan laporkan kerusakan segera.',
      'tips': [
        '🥼 Pakai alat pelindung',
        '📋 Ikuti petunjuk',
        '🧪 Bersihkan setelah pakai'
      ],
      'color': Color(0xFFF3E5F5),
    },
    {
      'image': 'assets/images/perawatan_olahraga.jpg',
      'title': 'Merawat Fasilitas Olahraga ⚽',
      'description': 'Gunakan sepatu yang sesuai, jangan menggunakan peralatan olahraga dengan kasar, simpan peralatan di tempatnya, dan laporkan kerusakan.',
      'tips': [
        '👟 Pakai sepatu olahraga',
        '🏀 Gunakan dengan hati-hati',
        '📦 Simpan di tempatnya'
      ],
      'color': Color(0xFFE0F2F1),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F3E8), // Warna background yang sama dengan home
      body: CustomScrollView(
        slivers: [
          // App Bar Custom
          SliverAppBar(
            backgroundColor: Color(0xFF637AB9), // Biru tua yang sama
            expandedHeight: 200.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF637AB9),
                      Color(0xFF8DA0CC),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    // Pattern dots background
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _DotsPatternPainter(
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '📚',
                                style: TextStyle(fontSize: 40),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Tips & Edukasi',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Pelajari cara merawat sarana prasarana',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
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
          ),

          // Konten Edukasi
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final item = _edukasiItems[index];
                return _buildEdukasiCard(item, index);
              },
              childCount: _edukasiItems.length,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEdukasiCard(Map<String, dynamic> item, int index) {
    return Container(
      margin: EdgeInsets.fromLTRB(20, index == 0 ? 20 : 10, 20, 10),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 15,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar dengan fallback
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: item['color'],
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: _buildImageWithFallback(
                    item['image'],
                    item['title'],
                  ),
                ),
              ),

              // Konten teks
              Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Judul
                    Text(
                      item['title'],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF31326F), // Warna teks biru tua
                      ),
                    ),
                    SizedBox(height: 10),

                    // Deskripsi
                    Text(
                      item['description'],
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 15),

                    // Tips
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: item['color'].withOpacity(0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '💡 Tips Penting:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF637AB9),
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 8),
                          ...(item['tips'] as List<String>).map((tip) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '• ',
                                    style: TextStyle(
                                      color: Color(0xFF637AB9),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      tip,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),

                    // Footer dengan ikon
                    SizedBox(height: 15),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.grey[200]!,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.thumb_up_alt_outlined,
                            color: Color(0xFF637AB9),
                            size: 16,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Tips bermanfaat untuk semua',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageWithFallback(String imagePath, String title) {
    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        // Fallback jika gambar tidak ditemukan
        return Container(
          color: Color(0xFF637AB9).withOpacity(0.1),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _getEmojiFromTitle(title),
                  style: TextStyle(fontSize: 50),
                ),
                SizedBox(height: 10),
                Text(
                  _getShortTitle(title),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF637AB9),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _getEmojiFromTitle(String title) {
    if (title.contains('Kursi')) return '🪑';
    if (title.contains('Meja')) return '📦';
    if (title.contains('Komputer')) return '💻';
    if (title.contains('Buku')) return '📚';
    if (title.contains('Laboratorium')) return '🔬';
    if (title.contains('Olahraga')) return '⚽';
    return '📖';
  }

  String _getShortTitle(String title) {
    return title.split(' ')[0]; // Ambil kata pertama
  }
}

// Custom painter untuk background pattern dots
class _DotsPatternPainter extends CustomPainter {
  final Color color;

  _DotsPatternPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final radius = 1.5;
    final spacing = 15.0;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}