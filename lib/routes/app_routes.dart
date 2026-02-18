import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

class ApiService {
  static const String baseUrl =
      'https://covalent-renita-unapplicably.ngrok-free.dev/api';

  // ============================================
  // AUTH
  // ============================================

  static Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );

      debugPrint('Login Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Login Error: $e');
      return {'success': false, 'message': 'Gagal terhubung ke server'};
    }
  }

  // ============================================
  // ORANG TUA (WALI)
  // ============================================

  static Future<Map<String, dynamic>> getWaliDashboard({
    required String token,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/ortu/dashboard'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Dashboard Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Dashboard Error: $e');
      return {'success': false, 'message': 'Gagal memuat dashboard'};
    }
  }

  static Future<Map<String, dynamic>> getProfilAnak({
    required String token,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/ortu/profil-anak'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Profil Anak Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Profil Anak Error: $e');
      return {'success': false, 'message': 'Gagal memuat profil anak'};
    }
  }

  static Future<Map<String, dynamic>> getPresensi({
    required String token,
    String? bulan, // format: "2026-01" atau kosong untuk bulan sekarang
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/ortu/presensi'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Presensi Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Presensi Error: $e');
      return {'success': false, 'message': 'Gagal memuat presensi'};
    }
  }

  static Future<Map<String, dynamic>> getPerkembangan({
    required String token,
    required String tanggal, // format: "2025-12-29"
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/ortu/perkembangan?tanggal=$tanggal'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Perkembangan Response: ${response.body}');

      final result = jsonDecode(response.body);

      // Handle case ketika data tidak ditemukan
      if (response.statusCode == 404 || result['success'] == false) {
        return {
          'success': false,
          'message': 'Data perkembangan tidak ditemukan untuk tanggal ini',
        };
      }

      return result;
    } catch (e) {
      debugPrint('Perkembangan Error: $e');
      return {'success': false, 'message': 'Gagal memuat perkembangan'};
    }
  }

  // ============================================
  // GURU
  // ============================================

  static Future<Map<String, dynamic>> getDataPengguna({
    required String token,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/admin/data-pengguna'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Data Pengguna Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Data Pengguna Error: $e');
      return {'success': false, 'message': 'Gagal memuat data pengguna'};
    }
  }

  static Future<Map<String, dynamic>> getDataPresensi({
    required String token,
    String? tanggal, // format: "2026-01-07"
    String? kelas, // contoh: "A"
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/admin/data-presensi'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Data Presensi Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Data Presensi Error: $e');
      return {'success': false, 'message': 'Gagal memuat data presensi'};
    }
  }

  // Method untuk simpan presensi (POST)
  static Future<Map<String, dynamic>> simpanPresensi({
    required String token,
    required String tanggal,
    required String kelas,
    required List<Map<String, dynamic>> presensiData,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/admin/data-presensi'),
        headers: {
          'token': token,
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'tanggal': tanggal,
          'kelas': kelas,
          'presensi': presensiData,
        }),
      );

      debugPrint('Simpan Presensi Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Simpan Presensi Error: $e');
      return {'success': false, 'message': 'Gagal menyimpan presensi'};
    }
  }

  // Method untuk simpan/update perkembangan
  static Future<Map<String, dynamic>> simpanPerkembangan({
    required String token,
    required String tanggal,
    required int siswaId,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/guru/perkembangan'),
        headers: {
          'token': token,
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'tanggal': tanggal, 'siswa_id': siswaId, ...data}),
      );

      debugPrint('Simpan Perkembangan Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Simpan Perkembangan Error: $e');
      return {'success': false, 'message': 'Gagal menyimpan perkembangan'};
    }
  }

  // ============================================
  // HELPER METHOD
  // ============================================

  /// Helper untuk mendapatkan full URL foto
  static String getPhotoUrl(String? photoPath) {
    if (photoPath == null || photoPath.isEmpty) {
      return '';
    }

    // Jika sudah full URL, return as is
    if (photoPath.startsWith('http')) {
      return photoPath;
    }

    // Gabungkan dengan base URL
    return 'https://covalent-renita-unapplicably.ngrok-free.dev/$photoPath';
  }
}
