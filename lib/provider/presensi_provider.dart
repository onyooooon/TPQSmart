import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/student_model.dart';
import '../service/api_service.dart';

class PresensiProvider extends ChangeNotifier {
  DateTime selectedDate = DateTime.now();
  bool isAllPresent = false;
  List<Student> students = [];
  
  bool isLoading = false;
  String? errorMessage;

  // Fetch presensi dari API berdasarkan tanggal
  Future<void> fetchPresensi(String token, DateTime date) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final tanggalStr = DateFormat('yyyy-MM-dd').format(date);
      final result = await ApiService.getPresensiByDate(
        token: token,
        tanggal: tanggalStr,
      );

      debugPrint('Fetch Presensi Result: $result');

      if (result['success'] == true && result['data'] != null) {
        final data = result['data'];
        
        // Parse data siswa dan presensi mereka
        if (data['students'] != null && data['students'] is List) {
          students = (data['students'] as List).map((item) {
            final student = Student(
              id: item['id'] ?? 0,
              name: item['nama_lengkap'] ?? '',
            );
            
            // Set status dari data presensi jika ada
            if (item['presensi'] != null) {
              final presensi = item['presensi'];
              final status = presensi['status']?.toString().toLowerCase() ?? '';
              
              if (status == 'hadir') {
                student.hadir = true;
              } else if (status == 'izin') {
                student.izin = true;
              } else if (status == 'sakit') {
                student.sakit = true;
              } else if (status == 'alpha' || status == 'alfa') {
                student.alfa = true;
              }
            }
            
            return student;
          }).toList();
        }
        
        errorMessage = null;
      } else {
        errorMessage = result['message'] ?? 'Gagal memuat presensi';
        students = [];
      }
    } catch (e) {
      errorMessage = 'Terjadi kesalahan: $e';
      students = [];
      debugPrint('Error fetching presensi: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  // Simpan presensi ke API
  Future<bool> savePresensi(String token) async {
    try {
      final tanggalStr = DateFormat('yyyy-MM-dd').format(selectedDate);
      
      // Konversi students ke format API
      final presensiData = students.map((s) {
        String status = 'alpha'; // default
        if (s.hadir) status = 'hadir';
        else if (s.izin) status = 'izin';
        else if (s.sakit) status = 'sakit';
        else if (s.alfa) status = 'alpha';
        
        return {
          'siswa_id': s.id,
          'status': status,
          'keterangan': '',
        };
      }).toList();

      final result = await ApiService.storePresensi(
        token: token,
        tanggal: tanggalStr,
        presensiData: presensiData,
      );

      debugPrint('Save Presensi Result: $result');

      if (result['success'] == true) {
        return true;
      } else {
        errorMessage = result['message'] ?? 'Gagal menyimpan presensi';
        return false;
      }
    } catch (e) {
      errorMessage = 'Terjadi kesalahan: $e';
      debugPrint('Error saving presensi: $e');
      return false;
    }
  }

  void selectDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  void toggleAllPresent() {
    isAllPresent = !isAllPresent;
    for (var student in students) {
      student.setStatus(isAllPresent ? 'hadir' : '');
    }
    notifyListeners();
  }

  void updateStudentStatus(Student student, String status) {
    student.setStatus(status);
    notifyListeners();
  }

  void reset() {
    selectedDate = DateTime.now();
    isAllPresent = false;
    students = [];
    isLoading = false;
    errorMessage = null;
    notifyListeners();
  }
}