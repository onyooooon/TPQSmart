import 'package:flutter/material.dart';
import '../service/api_service.dart';

class WaliDashboardProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  String? greeting;
  Map<String, dynamic>? siswa;
  String? tahunAjaran;

  Future<void> fetchDashboard(String token) async {
    isLoading = true;
    notifyListeners();

    debugPrint('🔑 TOKEN DIPAKAI: $token');

    try {
      final result = await ApiService.getWaliDashboard(token: token);

      debugPrint('📦 RESULT DASHBOARD: $result');

      if (result['success'] == true) {
        final data = result['data'];
        
        debugPrint('✅ DATA RECEIVED: $data');

        greeting = data['greeting'];
        siswa = data['siswa'];
        tahunAjaran = data['tahun_ajaran'];
        
        debugPrint('👤 SISWA: $siswa');
        debugPrint('📅 TAHUN AJARAN: $tahunAjaran');
        debugPrint('👋 GREETING: $greeting');

        errorMessage = null;
      } else {
        errorMessage = result['message'] ?? 'Gagal memuat dashboard';
        debugPrint('❌ API ERROR: $errorMessage');
      }
    } catch (e) {
      errorMessage = 'Tidak bisa terhubung ke server';
      debugPrint('💥 EXCEPTION: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  void reset() {
    isLoading = false;
    errorMessage = null;
    greeting = null;
    siswa = null;
    tahunAjaran = null;
    notifyListeners();
  }
}