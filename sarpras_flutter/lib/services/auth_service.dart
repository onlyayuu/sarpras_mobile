import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class AuthService {
  static const String baseUrl = 'http://127.0.0.1:8000/api';
  static String? _token;
  static User? _currentUser;

  // ========== SHARED PREFERENCES ==========
  static Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
    _token = token;
    print('💾 Token disimpan: $token');
  }

  static Future<void> _saveUser(Map<String, dynamic> userData) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user', jsonEncode(userData));
    _currentUser = User.fromJson(userData);
  }

  static Future<void> loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token');

    final userJson = prefs.getString('user');
    if (userJson != null) {
      _currentUser = User.fromJson(jsonDecode(userJson));
    }

    print('📂 Token loaded: ${_token != null}');
    print('📂 User loaded: ${_currentUser != null}');
  }

  static Future<void> clearSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('user');
    _token = null;
    _currentUser = null;
    print('🧹 Data cleared');
  }

  // ========== LOGIN ==========
  static Future<Map<String, dynamic>> login(
      String username, String password) async {
    try {
      print('🔗 Login URL: $baseUrl/login?username=$username&password=$password');

      final response = await http.get(
        Uri.parse('$baseUrl/login?username=$username&password=$password'),
        headers: {'Accept': 'application/json'},
      );

      print('📡 Status: ${response.statusCode}');
      print('📦 Response: ${response.body}');

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        _token = data['token'] as String?;
        _currentUser = User.fromJson(data['user'] as Map<String, dynamic>);

        // SIMPAN KE SHARED PREFERENCES
        if (_token != null) {
          await _saveToken(_token!);
        }
        await _saveUser(data['user']);

        print('✅ Login sukses! User: ${_currentUser?.namaPengguna}');

        return {
          'success': true,
          'message': data['message'] as String,
          'user': _currentUser,
          'token': _token,
        };
      } else {
        print('❌ Login gagal: ${data['message']}');
        return {
          'success': false,
          'message': data['message'] as String,
        };
      }
    } catch (e) {
      print('❌ Login Error: $e');
      return {
        'success': false,
        'message': 'Koneksi gagal: $e',
      };
    }
  }

  // ========== REGISTER ==========
  static Future<Map<String, dynamic>> register(
      String username, String password, String nama, String? email) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
          'nama_pengguna': nama,
          'email': email ?? '',
          'role': 'siswa',
        }),
      );

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        _token = data['token'] as String?;
        _currentUser = User.fromJson(data['user'] as Map<String, dynamic>);

        // SIMPAN KE SHARED PREFERENCES
        if (_token != null) {
          await _saveToken(_token!);
        }
        await _saveUser(data['user']);

        return {
          'success': true,
          'message': data['message'] as String,
          'user': _currentUser,
          'token': _token,
        };
      } else {
        return {
          'success': false,
          'message': data['message'] as String,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Koneksi gagal: $e',
      };
    }
  }

  // ========== PROFILE ==========
  static Future<Map<String, dynamic>> getProfile() async {
    try {
      await loadSavedData(); // PASTIKAN TOKEN TERLOAD

      if (_token == null) {
        return {'success': false, 'message': 'Belum login'};
      }

      final response = await http.get(
        Uri.parse('$baseUrl/profile'),
        headers: {
          'Authorization': _token!,
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        _currentUser = User.fromJson(data['user'] as Map<String, dynamic>);
        await _saveUser(data['user']);

        return {
          'success': true,
          'user': _currentUser,
        };
      } else {
        // Token expired/masalah, clear data
        if (data['message']?.contains('Token') ?? false) {
          await clearSavedData();
        }
        return {
          'success': false,
          'message': data['message'] as String,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Koneksi gagal: $e',
      };
    }
  }

  // ========== UPDATE PROFILE ==========
  static Future<Map<String, dynamic>> updateProfile({
    String? namaPengguna,
    String? email,
  }) async {
    try {
      if (_token == null) {
        await loadSavedData();
        if (_token == null) {
          return {'success': false, 'message': 'Belum login'};
        }
      }

      final Map<String, dynamic> bodyData = {};
      if (namaPengguna != null) bodyData['nama_pengguna'] = namaPengguna;
      if (email != null) bodyData['email'] = email;

      final response = await http.put(
        Uri.parse('$baseUrl/profile'),
        headers: {
          'Authorization': _token!,
          'Content-Type': 'application/json',
        },
        body: jsonEncode(bodyData),
      );

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        _currentUser = User.fromJson(data['user'] as Map<String, dynamic>);
        await _saveUser(data['user']);

        return {
          'success': true,
          'message': data['message'] as String,
          'user': _currentUser,
        };
      } else {
        return {
          'success': false,
          'message': data['message'] as String,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Koneksi gagal: $e',
      };
    }
  }

  // ========== TEST CONNECTION ==========
  static Future<bool> testConnection() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/test'));
      final data = jsonDecode(response.body);
      return data['success'] == true;
    } catch (e) {
      return false;
    }
  }

  // ========== HELPER METHODS ==========
  static Future<String?> getToken() async {
    if (_token == null) {
      await loadSavedData();
    }
    return _token;
  }

  static Future<User?> getCurrentUser() async {
    if (_currentUser == null) {
      await loadSavedData();
    }
    return _currentUser;
  }

  static Future<bool> isLoggedIn() async {
    if (_token == null) {
      await loadSavedData();
    }
    return _token != null;
  }

  static Future<void> logout() async {
    await clearSavedData();
  }
}