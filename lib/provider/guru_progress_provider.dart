import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/student_progress_model.dart';
import '../service/api_service.dart';

class GuruProgressProvider extends ChangeNotifier {
  DateTime selectedDate = DateTime.now();
  String selectedFilter = 'Semua';
  
  List<StudentProgress> _students = [];
  bool isLoading = false;
  String? errorMessage;

  List<StudentProgress> get filteredStudents {
    if (selectedFilter == 'Semua') return _students;
    if (selectedFilter == 'Sudah dicatat') {
      return _students.where((s) => s.hasProgress).toList();
    }
    return _students.where((s) => !s.hasProgress).toList();
  }

  /// Fetch perkembangan dari API - NO DUMMY DATA
  Future<void> fetchPerkembangan(String token, DateTime date) async {
    isLoading = true;
    errorMessage = null;
    _students = [];
    notifyListeners();

    try {
      final tanggalStr = DateFormat('yyyy-MM-dd').format(date);
      
      final result = await ApiService.getPerkembanganByDate(
        token: token,
        tanggal: tanggalStr,
      );

      debugPrint('Fetch Perkembangan Guru Result: $result');

      if (result['success'] == true && result['data'] != null) {
        final data = result['data'];
        
        // Parse data siswa dan perkembangan mereka dari API
        if (data['students'] != null && data['students'] is List) {
          _students = (data['students'] as List).map((item) {
            final siswaId = item['id'] ?? 0;
            final nama = item['nama_lengkap'] ?? '';
            
            // Cek apakah ada data perkembangan
            if (item['perkembangan'] != null) {
              final perkembangan = item['perkembangan'];
              
              // Build tilawati display
              String tilawatiDisplay = perkembangan['tilawati'] ?? '-';
              if (perkembangan['halaman'] != null && 
                  perkembangan['halaman'].toString().isNotEmpty &&
                  perkembangan['halaman'] != '-') {
                tilawatiDisplay = '${perkembangan['tilawati']} - ${perkembangan['halaman']}';
              }
              
              // Build hafalan display
              String hafalanDisplay = perkembangan['hafalan'] ?? '-';
              if (perkembangan['ayat'] != null && 
                  perkembangan['ayat'].toString().isNotEmpty &&
                  perkembangan['ayat'] != '-') {
                hafalanDisplay = '${perkembangan['hafalan']} (${perkembangan['ayat']})';
              }
              
              return StudentProgress(
                id: siswaId,
                name: nama,
                hasProgress: true,
                status: 'Sudah dicatat',
                data: ProgressData(
                  tilawati: tilawatiDisplay,
                  kemampuan: perkembangan['kemampuan'] ?? '-',
                  hafalan: hafalanDisplay,
                  tataKrama: perkembangan['tata_krama'] ?? '-',
                  catatan: perkembangan['catatan'] ?? '-',
                ),
              );
            } else {
              // Siswa belum ada perkembangan
              return StudentProgress.empty(id: siswaId, name: nama);
            }
          }).toList();
        } else {
          _students = [];
        }
        
        errorMessage = null;
      } else {
        errorMessage = result['message'] ?? 'Gagal memuat perkembangan';
        _students = [];
      }
    } catch (e) {
      errorMessage = 'Terjadi kesalahan: $e';
      _students = [];
      debugPrint('Error fetching perkembangan: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  /// Simpan perkembangan ke API
  Future<bool> saveProgress(
    String token,
    StudentProgress student,
    ProgressData data,
  ) async {
    try {
      final tanggalStr = DateFormat('yyyy-MM-dd').format(selectedDate);
      
      // Split tilawati jika ada format "Jilid X - Halaman Y"
      String tilawati = data.tilawati;
      String halaman = '';
      
      if (data.tilawati.contains(' - ')) {
        final parts = data.tilawati.split(' - ');
        tilawati = parts[0];
        halaman = parts.length > 1 ? parts[1] : '';
      }
      
      // Split hafalan jika ada format "Hafalan (Ayat)"
      String hafalan = data.hafalan;
      String ayat = '';
      
      if (data.hafalan.contains('(') && data.hafalan.contains(')')) {
        final regex = RegExp(r'(.*?)\s*\((.*?)\)');
        final match = regex.firstMatch(data.hafalan);
        if (match != null) {
          hafalan = match.group(1)?.trim() ?? data.hafalan;
          ayat = match.group(2)?.trim() ?? '';
        }
      }

      final result = await ApiService.storePerkembangan(
        token: token,
        siswaId: student.id,
        tanggal: tanggalStr,
        tilawati: tilawati,
        halaman: halaman,
        kemampuan: data.kemampuan,
        hafalan: hafalan,
        ayat: ayat,
        tataKrama: data.tataKrama == '-' ? '' : data.tataKrama,
        catatan: data.catatan == '-' ? '' : data.catatan,
      );

      debugPrint('Save Progress Result: $result');

      if (result['success'] == true) {
        // Update local data
        final index = _students.indexWhere((s) => s.id == student.id);
        if (index != -1) {
          _students[index] = student.copyWith(
            hasProgress: true,
            status: 'Sudah dicatat',
            data: data,
          );
          notifyListeners();
        }
        return true;
      } else {
        errorMessage = result['message'] ?? 'Gagal menyimpan perkembangan';
        return false;
      }
    } catch (e) {
      errorMessage = 'Terjadi kesalahan: $e';
      debugPrint('Error saving progress: $e');
      return false;
    }
  }

  void setFilter(String value) {
    selectedFilter = value;
    notifyListeners();
  }

  void setDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  void reset() {
    selectedDate = DateTime.now();
    selectedFilter = 'Semua';
    _students = [];
    isLoading = false;
    errorMessage = null;
    notifyListeners();
  }
}