import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/evaluation_model.dart';
import '../service/api_service.dart';

class EvaluationReportProvider extends ChangeNotifier {
  DateTime selectedDate = DateTime.now();
  List<EvaluationStudent> students = [];
  bool isLoading = false;
  String? errorMessage;

  void setDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  /// Fetch evaluation data dari API - NO DUMMY DATA
  Future<void> fetchEvaluation(String token, DateTime date) async {
    isLoading = true;
    errorMessage = null;
    students = [];
    notifyListeners();

    try {
      final tanggalStr = DateFormat('yyyy-MM-dd').format(date);
      
      // Gunakan endpoint perkembangan untuk evaluation
      final result = await ApiService.getPerkembanganByDate(
        token: token,
        tanggal: tanggalStr,
      );

      debugPrint('Fetch Evaluation Result: $result');

      if (result['success'] == true && result['data'] != null) {
        final data = result['data'];
        
        // Parse data siswa dan perkembangan mereka
        if (data['students'] != null && data['students'] is List) {
          students = (data['students'] as List).where((item) {
            // Hanya tampilkan siswa yang sudah ada perkembangan
            return item['perkembangan'] != null;
          }).map((item) {
            final perkembangan = item['perkembangan'];
            
            // Build tilawati display untuk tabel
            String tilawatiDisplay = perkembangan['tilawati'] ?? '-';
            if (perkembangan['halaman'] != null && 
                perkembangan['halaman'].toString().isNotEmpty &&
                perkembangan['halaman'] != '-') {
              tilawatiDisplay = '${perkembangan['tilawati']}/${perkembangan['halaman']}';
            }
            
            // Build hafalan display
            String hafalanDisplay = perkembangan['hafalan'] ?? '-';
            if (perkembangan['ayat'] != null && 
                perkembangan['ayat'].toString().isNotEmpty &&
                perkembangan['ayat'] != '-') {
              hafalanDisplay = '${perkembangan['hafalan']} (${perkembangan['ayat']})';
            }
            
            return EvaluationStudent(
              id: item['id'] ?? 0,
              name: item['nama_lengkap'] ?? '',
              tilawati: tilawatiDisplay,
              kemampuan: perkembangan['kemampuan'] ?? '-',
              photo: item['foto'] ?? '',
              detail: EvaluationDetail(
                tilawati: '${perkembangan['tilawati']} ${perkembangan['halaman'] ?? ''}',
                kemampuan: perkembangan['kemampuan'] ?? '-',
                hafalan: hafalanDisplay,
                tataKrama: perkembangan['tata_krama'] ?? '-',
                catatan: perkembangan['catatan'] ?? '-',
              ),
            );
          }).toList();
        } else {
          students = [];
        }
        
        errorMessage = null;
      } else {
        errorMessage = result['message'] ?? 'Gagal memuat data evaluasi';
        students = [];
      }
    } catch (e) {
      errorMessage = 'Terjadi kesalahan: $e';
      students = [];
      debugPrint('Error fetching evaluation: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  void reset() {
    selectedDate = DateTime.now();
    students = [];
    isLoading = false;
    errorMessage = null;
    notifyListeners();
  }
}