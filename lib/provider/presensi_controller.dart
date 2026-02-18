import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/presensi_model.dart';
import '../service/api_service.dart';

class PresensiController extends ChangeNotifier {
  DateTime currentMonth = DateTime.now();
  DateTime selectedDate = DateTime.now();

  List<PresensiModel> presensiData = [];
  bool isLoading = false;
  String? errorMessage;

  /// Fetch presensi dari API - NO DUMMY DATA
  Future<void> fetchPresensi(String token) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // Format bulan untuk API (optional, backend auto detect)
      final bulanStr = DateFormat('yyyy-MM').format(currentMonth);

      final result = await ApiService.getPresensi(
        token: token,
        bulan: bulanStr,
      );

      debugPrint('Fetch Presensi Wali Result: $result');

      if (result['success'] == true && result['data'] != null) {
        final data = result['data'];

        // Parse presensi array dari API
        if (data['presensi'] != null && data['presensi'] is List) {
          presensiData = (data['presensi'] as List)
              .map((item) => PresensiModel.fromJson(item))
              .toList();
        } else {
          presensiData = [];
        }

        errorMessage = null;
      } else {
        errorMessage = result['message'] ?? 'Gagal memuat presensi';
        presensiData = [];
      }
    } catch (e) {
      errorMessage = 'Terjadi kesalahan: $e';
      presensiData = [];
      debugPrint('Error fetching presensi: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  void selectDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  void nextMonth() {
    currentMonth = DateTime(currentMonth.year, currentMonth.month + 1);
    notifyListeners();
  }

  void prevMonth() {
    currentMonth = DateTime(currentMonth.year, currentMonth.month - 1);
    notifyListeners();
  }

  PresensiModel? getPresensi(DateTime date) {
    try {
      return presensiData.firstWhere(
        (e) =>
            e.date.year == date.year &&
            e.date.month == date.month &&
            e.date.day == date.day,
      );
    } catch (_) {
      return null;
    }
  }

  void reset() {
    currentMonth = DateTime.now();
    selectedDate = DateTime.now();
    presensiData = [];
    isLoading = false;
    errorMessage = null;
    notifyListeners();
  }
}
