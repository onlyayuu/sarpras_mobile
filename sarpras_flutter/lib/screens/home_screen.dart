import 'package:flutter/material.dart';
import 'pengaduan_screen.dart';
import 'edukasi_screen.dart';
import 'login_screen.dart'; // IMPORT LOGIN SCREEN

// --- DEFINISI WARNA BARU (Retro Pallete) ---
const Color kBackgroundColor = Color(0xFFF7F3E8); // Krem Muda/Beige
const Color kCardColor = Colors.white; // Putih untuk Kartu
const Color kPrimaryColor = Color(0xFF637AB9); // Biru Tua (Aksen Utama)
const Color kSecondaryColor = Color(0xFFE9A0A0); // Merah Muda (Aksen Sekunder)
const Color kTertiaryColor = Color(0xFFFFCC80); // Kuning/Oranye (Aksen Cerah)
const Color kTextColor = Color(0xFF31326F); // Teks Biru Tua
const Color kGreenColor = Color(0xFF81C784); // Hijau untuk status selesai

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<String> _sliderItems = [
    'assets/images/sarpras1.png',
    'assets/images/sarpras2.jpeg',
    'assets/images/sarpras3.jpeg',
  ];

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    _animationController.forward();

    // Auto slide
    _startAutoSlide();
  }

  void _startAutoSlide() {
    Future.delayed(Duration(seconds: 5), () {
      if (!mounted) return;
      if (_currentPage < _sliderItems.length - 1) {
        _pageController.nextPage(
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      } else {
        _pageController.animateToPage(
          0,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
      _startAutoSlide();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _onFeatureTap(String feature, BuildContext context) {
    switch (feature) {
      case 'pengaduan':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PengaduanScreen()),
        );
        break;
      case 'edukasi':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => EdukasiScreen()),
        );
        break;
      case 'history':
        _showComingSoon(context, 'History Pengaduan');
        break;
    }
  }

  void _showComingSoon(BuildContext context, String feature) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: kCardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: kPrimaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.construction, color: kPrimaryColor, size: 40),
              ),
              SizedBox(height: 15),
              Text(
                'Fitur Segera Hadir!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
              ),
              SizedBox(height: 10),
              Text(
                '$feature sedang dalam pengembangan',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    padding: EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: Text('Mengerti', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Method untuk logout - DIPINDAHKAN KE SINI
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Logout'),
        content: Text('Apakah Anda yakin ingin logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimaryColor,
            ),
            child: Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // Widget untuk menampilkan gambar dengan fallback
  Widget _buildImageWithFallback(String imagePath,
      {double? width, double? height}) {
    return Image.asset(
      imagePath,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        // Fallback jika gambar tidak ditemukan
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [kPrimaryColor, Color(0xFF8DA0CC)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Icon(
            Icons.photo,
            color: Colors.white,
            size: 40,
          ),
        );
      },
    );
  }

  // Mengubah tampilan kartu fitur agar lebih tebal dan retro
  Widget _buildFeatureCard(String title, String subtitle, IconData icon,
      Color color, String feature) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        decoration: BoxDecoration(
          color: kCardColor,
          borderRadius: BorderRadius.circular(20), // Sudut lebih membulat
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 0,
              blurRadius: 15,
              offset: Offset(0, 8), // Shadow lebih menonjol ke bawah
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => _onFeatureTap(feature, context),
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    // Menggunakan warna cerah sebagai latar belakang icon
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: color, size: 30),
                  ),
                  SizedBox(height: 10),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: kTextColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Mengubah tampilan stat item agar lebih retro
  Widget _buildStatItem(
      String label, String value, IconData icon, Color iconColor) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: kBackgroundColor, // Warna latar belakang terang
            borderRadius: BorderRadius.circular(15), // Sudut agak membulat
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Icon(icon, color: iconColor, size: 24),
        ),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: kTextColor,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  // --- Wiget Baru: Search Bar Tiruan Retro ---
  Widget _buildSearchBar() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(15), // Sudut bulat kuat
        border:
            Border.all(color: Colors.grey.shade300, width: 1.0), // Border tipis
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Cari pengaduan, status, atau sarpras...',
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
          prefixIcon: Icon(Icons.search, color: kPrimaryColor),
          suffixIcon: Icon(Icons.filter_list, color: kSecondaryColor),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor, // Latar belakang Krem Muda
      body: SafeArea(
        child: Column(
          children: [
            // Header/App Bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                color: kCardColor,
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: kPrimaryColor.withOpacity(0.1),
                    child: Icon(Icons.school, color: kPrimaryColor),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Laporin Sarpras',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: kTextColor,
                          ),
                        ),
                        Text(
                          'Kelola sarana prasarana dengan mudah',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.logout, color: kPrimaryColor),
                    onPressed: () {
                      _showLogoutDialog(
                          context); // PANGGIL METHOD YANG SUDAH DIPERBAIKI
                    },
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Search Bar Tiruan
                        _buildSearchBar(),

                        SizedBox(height: 15),

                        // Image Slider (Banner Promosi) - TANPA TITLE & SUBTITLE
                        Container(
                          height: 180,
                          margin: EdgeInsets.only(bottom: 30),
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(20), // Sudut bulat besar
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 15,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Stack(
                              children: [
                                PageView.builder(
                                  controller: _pageController,
                                  itemCount: _sliderItems.length,
                                  onPageChanged: (int page) {
                                    setState(() {
                                      _currentPage = page;
                                    });
                                  },
                                  itemBuilder: (context, index) {
                                    return Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: _buildImageWithFallback(
                                        _sliderItems[index],
                                        width: double.infinity,
                                        height: double.infinity,
                                      ),
                                    );
                                  },
                                ),

                                // Page Indicators
                                Positioned(
                                  bottom: 15,
                                  left: 0,
                                  right: 0,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(_sliderItems.length,
                                        (index) {
                                      return AnimatedContainer(
                                        duration: Duration(milliseconds: 300),
                                        margin:
                                            EdgeInsets.symmetric(horizontal: 4),
                                        width: _currentPage == index ? 20 : 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          color: _currentPage == index
                                              ? kTertiaryColor // Aksen Kuning
                                              : Colors.white.withOpacity(0.5),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                      );
                                    }),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Title untuk Fitur
                        Text(
                          'Layanan Cepat',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: kTextColor,
                          ),
                        ),
                        SizedBox(height: 15),

                        // Features Grid
                        GridView.count(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          children: [
                            _buildFeatureCard(
                              'Pengaduan Sarpras',
                              'Laporkan kerusakan segera',
                              Icons.report_problem,
                              kSecondaryColor, // Merah Muda
                              'pengaduan',
                            ),
                            _buildFeatureCard(
                              'Status Laporan',
                              'Pantau progress perbaikan',
                              Icons.track_changes,
                              kPrimaryColor, // Biru Tua
                              'history',
                            ),
                            _buildFeatureCard(
                              'Edukasi Sarpras',
                              'Pelajari perawatan sarpras',
                              Icons.menu_book,
                              kTertiaryColor, // Kuning/Oranye
                              'edukasi',
                            ),
                            _buildFeatureCard(
                              'Riwayat Saya',
                              'Lihat semua pengaduan Anda',
                              Icons.history,
                              kSecondaryColor, // Merah Muda
                              'history',
                            ),
                          ],
                        ),

                        SizedBox(height: 30),

                        // Title untuk Quick Stats
                        Text(
                          'Statistik Pengaduan Anda',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: kTextColor,
                          ),
                        ),
                        SizedBox(height: 15),

                        // Quick Stats
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: kCardColor,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatItem('Total', '12', Icons.assessment,
                                  kPrimaryColor),
                              _buildStatItem('Selesai', '8', Icons.check_circle,
                                  kGreenColor), // Hijau
                              _buildStatItem('Proses', '3', Icons.autorenew,
                                  kTertiaryColor),
                              _buildStatItem('Menunggu', '1', Icons.pending,
                                  kSecondaryColor),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
