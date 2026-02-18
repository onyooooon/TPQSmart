import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/perkembangan_model.dart';
import '../service/api_service.dart';

class PerkembanganController extends ChangeNotifier {
  DateTime _selectedDate = DateTime.now();
  bool isLoading = false;
  String? errorMessage;
  PerkembanganModel? currentData;

  DateTime get selectedDate => _selectedDate;

  void changeDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  /// Fetch data perkembangan dari API - NO DUMMY DATA
  Future<void> fetchPerkembangan(String token, DateTime date) async {
    isLoading = true;
    errorMessage = null;
    currentData = null;
    notifyListeners();

    try {
      // Format tanggal ke "YYYY-MM-DD"
      final tanggalStr = DateFormat('yyyy-MM-dd').format(date);

      final result = await ApiService.getPerkembangan(
        token: token,
        tanggal: tanggalStr,
      );

      debugPrint('Fetch Perkembangan Result: $result');

      if (result['success'] == true && result['data'] != null) {
        currentData = PerkembanganModel.fromJson(result['data']);
        errorMessage = null;
      } else {
        errorMessage =
            result['message'] ??
            'Data perkembangan tidak ditemukan untuk tanggal ini';
        currentData = null;
      }
    } catch (e) {
      errorMessage = 'Terjadi kesalahan: $e';
      currentData = null;
      debugPrint('Error fetching perkembangan: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  /// Get data by date - ONLY FROM API, NO FALLBACK DUMMY
  PerkembanganModel? getDataByDate(DateTime date) {
    return currentData;
  }

  void reset() {
    _selectedDate = DateTime.now();
    isLoading = false;
    errorMessage = null;
    currentData = null;
    notifyListeners();
  }
}
