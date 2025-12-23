// lib/screens/profile_page.dart
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';
import 'login_screen.dart';

// Definisikan warna retro yang konsisten
const Color retroPrimary = Color(0xFF637AB9);
const Color retroSecondary = Color(0xFFE9A0A0);
const Color retroTertiary = Color(0xFFFFCC80);
const Color retroBackground = Color(0xFFF7F3E8);
const Color retroCard = Colors.white;
const Color retroText = Color(0xFF31326F);

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  User? _user;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final user = await AuthService.getCurrentUser(); // PAKAI AWAIT
    setState(() {
      _user = user;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_user == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person_off, size: 60, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                'User tidak ditemukan',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Kembali'),
              ),
            ],
          ),
        ),
      );
    }

    return _buildProfileContent(_user!);
  }

  Widget _buildProfileContent(User user) {
    return Scaffold(
      backgroundColor: retroBackground,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: retroPrimary.withOpacity(0.05),
            elevation: 0,
            expandedHeight: 135.0,
            floating: false,
            pinned: true,
            flexibleSpace: LayoutBuilder(
              builder: (context, constraints) {
                return FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      color: retroPrimary.withOpacity(0.05),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        bottomRight: Radius.circular(15),
                      ),
                    ),
                    child: SafeArea(
                      bottom: false,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 65,
                              height: 65,
                              decoration: BoxDecoration(
                                color: retroPrimary.withOpacity(0.1),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: retroPrimary,
                                  width: 1,
                                ),
                              ),
                              child: Center(
                                child: Stack(
                                  children: [
                                    Center(
                                      child: Text(
                                        _getUserEmoji(user.role),
                                        style: TextStyle(fontSize: 26),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: -1,
                                      right: -1,
                                      child: Container(
                                        padding: EdgeInsets.all(2),
                                        decoration: BoxDecoration(
                                          color: _getRoleColor(user.role),
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: retroCard, width: 1),
                                        ),
                                        child: Text(
                                          _getRoleIcon(user.role),
                                          style: TextStyle(fontSize: 8),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              user.namaPengguna,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: retroText,
                              ),
                            ),
                            SizedBox(height: 1),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 1),
                              decoration: BoxDecoration(
                                color:
                                    _getRoleColor(user.role).withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                                border:
                                    Border.all(color: _getRoleColor(user.role)),
                              ),
                              child: Text(
                                user.role.toUpperCase(),
                                style: TextStyle(
                                  color: _getRoleColor(user.role),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 8,
                                ),
                              ),
                            ),
                            SizedBox(height: 1),
                            Text(
                              '@${user.username}',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Column(
                children: [
                  _buildStatsCard(),
                  SizedBox(height: 14),
                  _buildInfoSection(user),
                  SizedBox(height: 14),
                  _buildActionButtons(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard() {
    return Container(
      decoration: BoxDecoration(
        color: retroCard,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.analytics, color: retroPrimary, size: 18),
                SizedBox(width: 6),
                Text(
                  'Statistik Saya',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: retroText,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('12', 'Total', Icons.assignment),
                _buildStatItem(
                    '8', 'Selesai', Icons.check_circle, Colors.green),
                _buildStatItem('3', 'Proses', Icons.autorenew, retroTertiary),
                _buildStatItem('1', 'Menunggu', Icons.pending, retroSecondary),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon,
      [Color? color]) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: (color ?? retroPrimary).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color ?? retroPrimary, size: 18),
        ),
        SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: retroText,
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 9,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoSection(User user) {
    return Container(
      decoration: BoxDecoration(
        color: retroCard,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info, color: retroPrimary, size: 18),
                SizedBox(width: 6),
                Text(
                  'Informasi Detail',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: retroText,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            _buildInfoRow(Icons.person, 'ID Pengguna', user.idUser.toString()),
            _buildInfoRow(Icons.email, 'Email', user.email ?? '-'),
            _buildInfoRow(Icons.people, 'Role', user.role),
            _buildInfoRow(Icons.calendar_today, 'Bergabung', '1 Jan 2024'),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: retroBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: retroPrimary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: retroPrimary, size: 16),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 1),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: retroText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: retroCard,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            _buildActionButton(
              context,
              icon: Icons.edit,
              label: 'Edit Profile',
              color: retroPrimary,
              onTap: () {
                _showEditProfileDialog(context);
              },
            ),
            SizedBox(height: 6),
            _buildActionButton(
              context,
              icon: Icons.settings,
              label: 'Pengaturan',
              color: retroTertiary,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('Fitur pengaturan akan segera hadir! 🛠️')));
              },
            ),
            SizedBox(height: 6),
            _buildActionButton(
              context,
              icon: Icons.help,
              label: 'Bantuan',
              color: Color(0xFF637AB9),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('Butuh bantuan? Hubungi admin! 📞')));
              },
            ),
            SizedBox(height: 6),
            _buildActionButton(
              context,
              icon: Icons.logout,
              label: 'Logout',
              color: retroSecondary,
              onTap: () {
                _showLogoutDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 16),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: retroText,
                  ),
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 12),
            ],
          ),
        ),
      ),
    );
  }

  // Helper methods
  String _getUserEmoji(String role) {
    switch (role) {
      case 'siswa':
        return '👩‍🎓';
      case 'guru':
        return '👨‍🏫';
      case 'admin':
        return '👨‍💼';
      default:
        return '👤';
    }
  }

  String _getRoleIcon(String role) {
    switch (role) {
      case 'siswa':
        return '🎓';
      case 'guru':
        return '👨‍🏫';
      case 'admin':
        return '👨‍💼';
      default:
        return '👤';
    }
  }

  Color _getRoleColor(String role) {
    switch (role) {
      case 'siswa':
        return Colors.blue;
      case 'guru':
        return Colors.green;
      case 'admin':
        return Colors.purple;
      default:
        return retroPrimary;
    }
  }

  void _showEditProfileDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit Profile'),
        content: Text('Fitur edit profile akan segera hadir! ✨'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _showLogoutDialog(BuildContext context) async {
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
            onPressed: () async {
              await AuthService.logout(); // PAKAI AWAIT
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: retroSecondary,
            ),
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }
}