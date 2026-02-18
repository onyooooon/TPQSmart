import 'package:flutter/material.dart';
import '../service/api_service.dart';

class GuruDashboardProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  
  String? greeting;
  Map<String, dynamic>? guruData;
  String? tahunAjaran;

  Future<void> fetchDashboard(String token) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await ApiService.getGuruDashboard(token: token);
      
      debugPrint('GURU DASHBOARD RESULT: $result');

      if (result['success'] == true && result['data'] != null) {
        final data = result['data'];
        greeting = data['greeting'];
        guruData = data['guru'];
        tahunAjaran = data['tahun_ajaran'];
        errorMessage = null;
      } else {
        errorMessage = result['message'] ?? 'Gagal memuat dashboard';
      }
    } catch (e) {
      errorMessage = 'Terjadi kesalahan: $e';
      debugPrint('Error fetching guru dashboard: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  void reset() {
    isLoading = false;
    errorMessage = null;
    greeting = null;
    guruData = null;
    tahunAjaran = null;
    notifyListeners();
  }
}