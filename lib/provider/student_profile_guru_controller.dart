import 'package:flutter/material.dart';
import '../models/profile_student_guru_model.dart';
import '../service/api_service.dart';

class ProfileStudentController extends ChangeNotifier {
  final TextEditingController searchController = TextEditingController();

  List<Siswa> allSiswa = [];
  List<Siswa> filteredSiswa = [];
  bool isLoading = false;
  String? errorMessage;

  ProfileStudentController() {
    searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    search(searchController.text);
  }

  /// Fetch data siswa dari API GURU
  Future<void> fetchSiswaList(String token) async {
    isLoading = true;
    errorMessage = null;
    allSiswa = [];
    filteredSiswa = [];
    notifyListeners();

    try {
      debugPrint('🔍 Fetching siswa list with token: $token');

      // Gunakan endpoint guru/profil-siswa
      final result = await ApiService.getProfilSiswa(token: token);

      debugPrint('📦 RAW API Response: $result');

      if (result['success'] == true) {
        debugPrint('✅ API Success');

        // CEK BERBAGAI FORMAT RESPONSE
        dynamic siswaData;

        // Format 1: { success: true, data: [...] }
        if (result['data'] != null) {
          siswaData = result['data'];
          debugPrint('📋 Data found in result["data"]');
        }
        // Format 2: { success: true, siswa: [...] }
        else if (result['siswa'] != null) {
          siswaData = result['siswa'];
          debugPrint('📋 Data found in result["siswa"]');
        }
        // Format 3: { success: true, students: [...] }
        else if (result['students'] != null) {
          siswaData = result['students'];
          debugPrint('📋 Data found in result["students"]');
        }

        debugPrint('📊 Siswa Data Type: ${siswaData.runtimeType}');
        debugPrint('📊 Siswa Data: $siswaData');

        // Parse array siswa dari response
        if (siswaData is List) {
          debugPrint('✅ Data is List with ${siswaData.length} items');

          if (siswaData.isEmpty) {
            debugPrint('⚠️ WARNING: List is empty!');
            errorMessage = 'Belum ada data siswa';
          } else {
            // Parse setiap item
            for (var i = 0; i < siswaData.length; i++) {
              try {
                final item = siswaData[i];
                debugPrint('👤 Parsing siswa #$i: $item');

                final siswa = Siswa.fromJson(item);
                allSiswa.add(siswa);

                debugPrint('✅ Siswa #$i parsed: ${siswa.nama}');
              } catch (e) {
                debugPrint('❌ Error parsing siswa #$i: $e');
              }
            }

            filteredSiswa = allSiswa;
            debugPrint('✅ Total parsed: ${allSiswa.length} siswa');
          }
        } else if (siswaData is Map) {
          debugPrint('⚠️ Data is Map, not List');

          // Coba cek apakah ada nested array
          if (siswaData['items'] != null && siswaData['items'] is List) {
            siswaData = siswaData['items'];
            debugPrint('📋 Found nested items array');
          } else if (siswaData['data'] != null && siswaData['data'] is List) {
            siswaData = siswaData['data'];
            debugPrint('📋 Found nested data array');
          } else {
            debugPrint(
              '❌ Cannot find array in Map structure: ${siswaData.keys}',
            );
            errorMessage = 'Format data tidak sesuai';
          }
        } else {
          debugPrint(
            '❌ Data is neither List nor Map: ${siswaData.runtimeType}',
          );
          errorMessage = 'Format data tidak valid';
          allSiswa = [];
          filteredSiswa = [];
        }
      } else {
        errorMessage = result['message'] ?? 'Gagal memuat data siswa';
        debugPrint('❌ API Failed: $errorMessage');
        allSiswa = [];
        filteredSiswa = [];
      }
    } catch (e, stackTrace) {
      errorMessage = 'Terjadi kesalahan: $e';
      allSiswa = [];
      filteredSiswa = [];
      debugPrint('❌ Exception: $e');
      debugPrint('📍 StackTrace: $stackTrace');
    }

    isLoading = false;
    notifyListeners();

    debugPrint('🏁 Final Result: ${allSiswa.length} siswa loaded');
  }

  void search(String query) {
    if (query.isEmpty) {
      filteredSiswa = allSiswa;
    } else {
      filteredSiswa = allSiswa
          .where(
            (s) =>
                s.nama.toLowerCase().contains(query.toLowerCase()) ||
                s.nis.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }
    notifyListeners();
  }

  void reset() {
    allSiswa = [];
    filteredSiswa = [];
    isLoading = false;
    errorMessage = null;
    searchController.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    searchController.removeListener(_onSearchChanged);
    searchController.dispose();
    super.dispose();
  }
}
