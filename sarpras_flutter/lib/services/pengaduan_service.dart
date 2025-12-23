import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pengaduan_model.dart';
import '../models/item_model.dart';
import '../models/lokasi_model.dart';
import 'auth_service.dart';

class PengaduanService {
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // GET DROPDOWN DATA
  static Future<Map<String, dynamic>> getDropdown() async {
    try {
      print('🔗 Fetch dropdown dari: $baseUrl/dropdown');

      final response = await http.get(
        Uri.parse('$baseUrl/dropdown'),
        headers: {'Accept': 'application/json'},
      );

      print('📡 Dropdown Status: ${response.statusCode}');

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        final List<Item> items = (data['items'] as List)
            .map((json) => Item.fromJson(json))
            .toList();

        final List<Lokasi> lokasi = (data['lokasi'] as List)
            .map((json) => Lokasi.fromJson(json))
            .toList();

        return {
          'success': true,
          'items': items,
          'lokasi': lokasi,
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Gagal mengambil data',
        };
      }
    } catch (e) {
      print('❌ Dropdown Error: $e');
      return {
        'success': false,
        'message': 'Koneksi gagal: $e',
      };
    }
  }

  // BUAT PENGADUAN BARU
  static Future<Map<String, dynamic>> createPengaduan({
    required String namaPengaduan,
    required String lokasi,
    String? deskripsi,
    int? idItem,
  }) async {
    try {
      // PERBAIKAN: await getToken() karena return Future
      final token = await AuthService.getToken();

      if (token == null) {
        return {
          'success': false,
          'message': 'Silakan login terlebih dahulu',
        };
      }

      print('🔗 Buat pengaduan ke: $baseUrl/pengaduan');

      final response = await http.post(
        Uri.parse('$baseUrl/pengaduan'),
        headers: {
          'Authorization': token,  // token sudah String? bukan Future
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'nama_pengaduan': namaPengaduan,
          'lokasi': lokasi,
          'deskripsi': deskripsi ?? '',
          'id_item': idItem,
        }),
      );

      print('📡 Create Pengaduan Status: ${response.statusCode}');
      print('📦 Response: ${response.body}');

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        return {
          'success': true,
          'message': data['message'],
          'id_pengaduan': data['data']?['id_pengaduan'],
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Gagal membuat pengaduan',
        };
      }
    } catch (e) {
      print('❌ Create Pengaduan Error: $e');
      return {
        'success': false,
        'message': 'Koneksi gagal: $e',
      };
    }
  }

  // GET HISTORY PENGADUAN
  static Future<Map<String, dynamic>> getHistory() async {
    try {
      // PERBAIKAN: await getToken()
      final token = await AuthService.getToken();

      if (token == null) {
        return {
          'success': false,
          'message': 'Silakan login terlebih dahulu',
        };
      }

      print('🔗 Get history dari: $baseUrl/pengaduan/history');

      final response = await http.get(
        Uri.parse('$baseUrl/pengaduan/history'),
        headers: {
          'Authorization': token,  // token sudah String?
          'Accept': 'application/json',
        },
      );

      print('📡 History Status: ${response.statusCode}');

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        final List<Pengaduan> pengaduanList = (data['data'] as List)
            .map((json) => Pengaduan.fromJson(json))
            .toList();

        return {
          'success': true,
          'data': pengaduanList,
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Gagal mengambil history',
        };
      }
    } catch (e) {
      print('❌ History Error: $e');
      return {
        'success': false,
        'message': 'Koneksi gagal: $e',
      };
    }
  }

  // GET ITEMS ONLY
  static Future<List<Item>> getItems() async {
    final result = await getDropdown();
    if (result['success'] == true) {
      return result['items'] as List<Item>;
    }
    return [];
  }

  // GET LOKASI ONLY
  static Future<List<Lokasi>> getLokasi() async {
    final result = await getDropdown();
    if (result['success'] == true) {
      return result['lokasi'] as List<Lokasi>;
    }
    return [];
  }
}