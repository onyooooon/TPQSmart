import 'package:flutter/material.dart';
import '../service/api_service.dart';

class AuthProvider with ChangeNotifier {
  String? token;
  String? role;
  Map<String, dynamic>? user;
  String? errorMessage;

  bool get isLoggedIn => token != null;

  Future<bool> login(String username, String password) async {
    errorMessage = null;
    
    final result = await ApiService.login(
      username: username,
      password: password,
    );

    debugPrint('Login Result: $result');

    if (result['success'] == true) {
      final data = result['data'];
      
      // Simpan token dan data user
      token = data['token'];
      role = data['role'];
      user = data;
      
      debugPrint('✅ Login Success - Token: $token, Role: $role');
      
      notifyListeners();
      return true;
    } else {
      errorMessage = result['message'] ?? 'Login gagal';
      debugPrint('❌ Login Failed: $errorMessage');
      
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    if (token != null) {
      // Call logout API
      await ApiService.logout(token: token!);
    }
    
    // Clear local data
    token = null;
    role = null;
    user = null;
    errorMessage = null;
    
    notifyListeners();
  }

  void clearError() {
    errorMessage = null;
    notifyListeners();
  }
}