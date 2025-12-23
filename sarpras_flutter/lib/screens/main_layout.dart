import 'package:flutter/material.dart';
import 'package:sarpras_flutter/screens/edukasi_screen.dart';
import 'package:sarpras_flutter/services/auth_service.dart'; // TAMBAH INI
import 'home_screen.dart';
import 'pengaduan_screen.dart';
import 'profile_screen.dart';
import 'history_screen.dart';

// --- Ekstensi untuk Warna Hex ---
extension HexColor on Color {
  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceAll('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}

// --- Definisi Warna Palet ---
final Color retroPrimary = HexColor.fromHex('#03A6A1');
final Color retroUnselected = HexColor.fromHex('#FFE3BB');
final Color retroSelected = HexColor.fromHex('#FF4F0F');
final Color retroAccent = HexColor.fromHex('#FFA673');

// --- Widget Layout Utama ---
class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 2; // Default ke HOME
  bool _isLoading = true;

  // Daftar Widget Halaman
  late final List<Widget> _widgetOptions;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Load token dan user data
    await AuthService.loadSavedData();

    setState(() {
      _widgetOptions = <Widget>[
        HistoryScreen(),
        EdukasiScreen(),
        HomeScreen(),
        PengaduanScreen(),
        ProfilePage(), // ProfilePage TANPA parameter
      ];
      _isLoading = false;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      // Body akan berubah sesuai item yang dipilih
      body: _widgetOptions.elementAt(_selectedIndex),

      // Menggunakan extendBody: true agar Nav Bar terlihat mengambang
      extendBody: true,

      // Implementasi Bottom Navigation Bar
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30.0),
            topRight: Radius.circular(30.0),
            bottomLeft: Radius.circular(10.0),
            bottomRight: Radius.circular(10.0),
          ),
          child: BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.history),
                label: 'History',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.menu_book),
                label: 'Edukasi',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.home, size: 30),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.add_circle),
                label: 'Pengaduan',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
            currentIndex: _selectedIndex,
            selectedItemColor: retroSelected,
            unselectedItemColor: retroUnselected,
            backgroundColor: retroPrimary,
            type: BottomNavigationBarType.fixed,
            onTap: _onItemTapped,
          ),
        ),
      ),
    );
  }
}
