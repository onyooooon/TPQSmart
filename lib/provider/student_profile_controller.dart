import 'package:flutter/material.dart';
import '../models/student_profile_model.dart';
import '../service/api_service.dart';

class StudentProfileController extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  StudentProfile? profile;

  /// Fetch profil anak dari API - NO DUMMY DATA
  Future<void> fetchProfile(String token) async {
    isLoading = true;
    errorMessage = null;
    profile = null;
    notifyListeners();

    try {
      final result = await ApiService.getProfilAnak(token: token);
      
      debugPrint('Fetch Profile Result: $result');

      if (result['success'] == true && result['data'] != null) {
        profile = StudentProfile.fromJson(result['data']);
        errorMessage = null;
      } else {
        errorMessage = result['message'] ?? 'Gagal memuat profil';
        profile = null;
      }
    } catch (e) {
      errorMessage = 'Terjadi kesalahan: $e';
      profile = null;
      debugPrint('Error fetching profile: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  /// Get profile - ONLY FROM API, NO FALLBACK DUMMY
  StudentProfile? getProfile() {
    return profile;
  }

  void reset() {
    isLoading = false;
    errorMessage = null;
    profile = null;
    notifyListeners();
  }
}