library api_service;

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

class ApiService {
  static const String baseUrl =
      'https://concordantly-scrobiculate-loyd.ngrok-free.dev/api';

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

  static Future<Map<String, dynamic>> logout({required String token}) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/logout'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Logout Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Logout Error: $e');
      return {'success': false, 'message': 'Gagal logout'};
    }
  }

  // ============================================
  // ORANG TUA (WALI) - SESUAI ROUTES BACKEND
  // ============================================

  /// GET /api/ortu/dashboard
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

  /// GET /api/ortu/profil-anak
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

  /// GET /api/ortu/presensi
  static Future<Map<String, dynamic>> getPresensi({
    required String token,
    String? bulan,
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

  /// GET /api/ortu/presensi/by-date?start_date={}&end_date={}
  static Future<Map<String, dynamic>> getPresensiByDateRange({
    required String token,
    required String startDate,
    required String endDate,
  }) async {
    try {
      final response = await http.get(
        Uri.parse(
          '$baseUrl/ortu/presensi/by-date?start_date=$startDate&end_date=$endDate',
        ),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Presensi By Date Range Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Presensi By Date Range Error: $e');
      return {'success': false, 'message': 'Gagal memuat presensi'};
    }
  }

  /// GET /api/ortu/perkembangan?tanggal=YYYY-MM-DD
  static Future<Map<String, dynamic>> getPerkembangan({
    required String token,
    required String tanggal,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/ortu/perkembangan?tanggal=$tanggal'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Perkembangan Response: ${response.body}');
      final result = jsonDecode(response.body);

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

  /// GET /api/ortu/perkembangan/by-date?start_date={}&end_date={}
  static Future<Map<String, dynamic>> getPerkembanganByDateRange({
    required String token,
    required String startDate,
    required String endDate,
  }) async {
    try {
      final response = await http.get(
        Uri.parse(
          '$baseUrl/ortu/perkembangan/by-date?start_date=$startDate&end_date=$endDate',
        ),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Perkembangan By Date Range Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Perkembangan By Date Range Error: $e');
      return {'success': false, 'message': 'Gagal memuat perkembangan'};
    }
  }

  // ============================================
  // GURU - SESUAI ROUTES BACKEND
  // ============================================

  /// GET /api/guru/dashboard
  static Future<Map<String, dynamic>> getGuruDashboard({
    required String token,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/guru/dashboard'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Guru Dashboard Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Guru Dashboard Error: $e');
      return {'success': false, 'message': 'Gagal memuat dashboard'};
    }
  }

  /// GET /api/guru/profil-siswa
  static Future<Map<String, dynamic>> getProfilSiswa({
    required String token,
  }) async {
    try {
      debugPrint('🌐 Calling: $baseUrl/guru/profil-siswa');
      debugPrint('🔑 Token: $token');

      final response = await http.get(
        Uri.parse('$baseUrl/guru/profil-siswa'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('📡 Status Code: ${response.statusCode}');
      debugPrint('📦 Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        debugPrint('✅ Decoded successfully');
        return decoded;
      } else {
        debugPrint('❌ HTTP Error: ${response.statusCode}');
        return {
          'success': false,
          'message': 'HTTP Error ${response.statusCode}',
        };
      }
    } catch (e, stackTrace) {
      debugPrint('❌ Profil Siswa Error: $e');
      debugPrint('📍 StackTrace: $stackTrace');
      return {'success': false, 'message': 'Gagal memuat profil siswa: $e'};
    }
  }

  /// GET /api/guru/profil-siswa/detail/{nis}
  static Future<Map<String, dynamic>> getProfilSiswaDetail({
    required String token,
    required String nis,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/guru/profil-siswa/detail/$nis'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Profil Siswa Detail Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Profil Siswa Detail Error: $e');
      return {'success': false, 'message': 'Gagal memuat detail siswa'};
    }
  }

  /// GET /api/guru/profil-siswa/search?q={query}
  static Future<Map<String, dynamic>> searchSiswa({
    required String token,
    required String query,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/guru/profil-siswa/search?q=$query'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Search Siswa Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Search Siswa Error: $e');
      return {'success': false, 'message': 'Gagal mencari siswa'};
    }
  }

  /// GET /api/guru/presensi
  static Future<Map<String, dynamic>> getGuruPresensi({
    required String token,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/guru/presensi'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Guru Presensi Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Guru Presensi Error: $e');
      return {'success': false, 'message': 'Gagal memuat presensi'};
    }
  }

  /// GET /api/guru/presensi/by-date?tanggal=YYYY-MM-DD
  static Future<Map<String, dynamic>> getPresensiByDate({
    required String token,
    required String tanggal,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/guru/presensi/by-date?tanggal=$tanggal'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Presensi By Date Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Presensi By Date Error: $e');
      return {'success': false, 'message': 'Gagal memuat presensi'};
    }
  }

  /// POST /api/guru/presensi/store
  static Future<Map<String, dynamic>> storePresensi({
    required String token,
    required String tanggal,
    required List<Map<String, dynamic>> presensiData,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/guru/presensi/store'),
        headers: {
          'token': token,
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'tanggal': tanggal, 'presensi': presensiData}),
      );

      debugPrint('Store Presensi Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Store Presensi Error: $e');
      return {'success': false, 'message': 'Gagal menyimpan presensi'};
    }
  }

  /// POST /api/guru/presensi/update-single
  static Future<Map<String, dynamic>> updateSinglePresensi({
    required String token,
    required int siswaId,
    required String tanggal,
    required String status,
    String? keterangan,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/guru/presensi/update-single'),
        headers: {
          'token': token,
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'siswa_id': siswaId,
          'tanggal': tanggal,
          'status': status,
          'keterangan': keterangan ?? '',
        }),
      );

      debugPrint('Update Single Presensi Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Update Single Presensi Error: $e');
      return {'success': false, 'message': 'Gagal update presensi'};
    }
  }

  /// GET /api/guru/perkembangan
  static Future<Map<String, dynamic>> getGuruPerkembangan({
    required String token,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/guru/perkembangan'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Guru Perkembangan Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Guru Perkembangan Error: $e');
      return {'success': false, 'message': 'Gagal memuat perkembangan'};
    }
  }

  /// GET /api/guru/perkembangan/by-date?tanggal=YYYY-MM-DD
  static Future<Map<String, dynamic>> getPerkembanganByDate({
    required String token,
    required String tanggal,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/guru/perkembangan/by-date?tanggal=$tanggal'),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Perkembangan By Date Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Perkembangan By Date Error: $e');
      return {'success': false, 'message': 'Gagal memuat perkembangan'};
    }
  }

  /// GET /api/guru/perkembangan/detail?siswa_id={id}&tanggal=YYYY-MM-DD
  static Future<Map<String, dynamic>> getPerkembanganDetail({
    required String token,
    required int siswaId,
    required String tanggal,
  }) async {
    try {
      final response = await http.get(
        Uri.parse(
          '$baseUrl/guru/perkembangan/detail?siswa_id=$siswaId&tanggal=$tanggal',
        ),
        headers: {'token': token, 'Accept': 'application/json'},
      );

      debugPrint('Perkembangan Detail Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Perkembangan Detail Error: $e');
      return {'success': false, 'message': 'Gagal memuat detail perkembangan'};
    }
  }

  /// POST /api/guru/perkembangan/store
  static Future<Map<String, dynamic>> storePerkembangan({
    required String token,
    required int siswaId,
    required String tanggal,
    required String tilawati,
    required String halaman,
    required String kemampuan,
    required String hafalan,
    required String ayat,
    required String tataKrama,
    required String catatan,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/guru/perkembangan/store'),
        headers: {
          'token': token,
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'siswa_id': siswaId,
          'tanggal': tanggal,
          'tilawati': tilawati,
          'halaman': halaman,
          'kemampuan': kemampuan,
          'hafalan': hafalan,
          'ayat': ayat,
          'tata_krama': tataKrama,
          'catatan': catatan,
        }),
      );

      debugPrint('Store Perkembangan Response: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint('Store Perkembangan Error: $e');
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
    return 'https://concordantly-scrobiculate-loyd.ngrok-free.dev/$photoPath';
  }
}
