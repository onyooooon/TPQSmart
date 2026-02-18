import 'package:flutter/material.dart';

class Siswa {
  final int id;
  final int? userId;
  final String nis;
  final String nama;
  final String kelas;
  final String gender;
  final String tempatLahir;
  final String tanggalLahir;
  final int umur;
  final String namaOrtu;
  final String waOrtu;
  final String alamat;
  final String foto;

  Siswa({
    required this.id,
    this.userId,
    required this.nis,
    required this.nama,
    required this.kelas,
    required this.gender,
    required this.tempatLahir,
    required this.tanggalLahir,
    required this.umur,
    required this.namaOrtu,
    required this.waOrtu,
    required this.alamat,
    required this.foto,
  });

  /// Factory untuk mapping dari API response - FLEXIBLE VERSION
  factory Siswa.fromJson(Map<String, dynamic> json) {
    debugPrint('🔄 Parsing Siswa from: $json');
    
    // Parse ID
    int id = 0;
    if (json['id'] != null) {
      id = json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0;
    }
    
    // Parse User ID
    int? userId;
    if (json['user_id'] != null) {
      userId = json['user_id'] is int ? json['user_id'] : int.tryParse(json['user_id'].toString());
    }
    
    // Parse NIS
    String nis = json['nis']?.toString() ?? '';
    
    // Parse Nama
    String nama = json['nama_lengkap']?.toString() ?? 
                  json['nama']?.toString() ?? 
                  json['name']?.toString() ?? '';
    
    // Parse Kelas
    String kelas = json['kelas']?.toString() ?? '';
    
    // Parse Gender
    String gender = json['jenis_kelamin']?.toString() ?? 
                    json['gender']?.toString() ?? '';
    
    // Parse Tempat Lahir & Tanggal Lahir
    String tempatLahir = '';
    String tanggalLahir = '';
    int umur = 0;

    // Cek apakah ada field tempat_lahir terpisah
    if (json['tempat_lahir'] != null) {
      tempatLahir = json['tempat_lahir'].toString();
    }

    // Cek apakah ada field tanggal_lahir
    if (json['tanggal_lahir'] != null) {
      tanggalLahir = json['tanggal_lahir'].toString();
      
      // Hitung umur dari tanggal lahir
      try {
        final birthDate = DateTime.parse(tanggalLahir);
        final today = DateTime.now();
        umur = today.year - birthDate.year;
        if (today.month < birthDate.month ||
            (today.month == birthDate.month && today.day < birthDate.day)) {
          umur--;
        }
      } catch (e) {
        debugPrint('⚠️ Error parsing birth date: $e');
        umur = 0;
      }
    }
    
    // Jika ada field 'umur' langsung dari API
    if (json['umur'] != null) {
      umur = json['umur'] is int ? json['umur'] : int.tryParse(json['umur'].toString()) ?? umur;
    }

    // Parse Nama Orang Tua - CEK BERBAGAI KEMUNGKINAN
    String namaOrtu = '';
    
    // Cek dari relasi user
    if (json['user'] != null && json['user'] is Map) {
      namaOrtu = json['user']['name']?.toString() ?? '';
    }
    
    // Jika masih kosong, cek field langsung
    if (namaOrtu.isEmpty && json['nama_orang_tua'] != null) {
      namaOrtu = json['nama_orang_tua'].toString();
    }
    
    // Jika masih kosong, cek field alternatif
    if (namaOrtu.isEmpty && json['wali'] != null) {
      namaOrtu = json['wali'].toString();
    }
    
    // Parse No HP
    String waOrtu = json['no_hp']?.toString() ?? 
                    json['no_handphone']?.toString() ?? 
                    json['phone']?.toString() ?? '';
    
    // Parse Alamat
    String alamat = json['alamat']?.toString() ?? 
                    json['address']?.toString() ?? '';
    
    // Parse Foto
    String foto = json['foto']?.toString() ?? 
                  json['photo']?.toString() ?? 
                  json['avatar']?.toString() ?? '';

    debugPrint('✅ Parsed Siswa: ID=$id, Nama=$nama, NIS=$nis, Kelas=$kelas');

    return Siswa(
      id: id,
      userId: userId,
      nis: nis,
      nama: nama,
      kelas: kelas,
      gender: gender,
      tempatLahir: tempatLahir,
      tanggalLahir: tanggalLahir,
      umur: umur,
      namaOrtu: namaOrtu,
      waOrtu: waOrtu,
      alamat: alamat,
      foto: foto,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'nis': nis,
      'nama_lengkap': nama,
      'kelas': kelas,
      'jenis_kelamin': gender,
      'tempat_lahir': tempatLahir,
      'tanggal_lahir': tanggalLahir,
      'umur': umur,
      'alamat': alamat,
      'no_hp': waOrtu,
      'foto': foto,
    };
  }

  /// Helper untuk display tanggal lahir lengkap
  String get tanggalLahirDisplay {
    if (tempatLahir.isNotEmpty && tanggalLahir.isNotEmpty) {
      try {
        final date = DateTime.parse(tanggalLahir);
        final months = [
          'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
          'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
        ];
        return '$tempatLahir, ${date.day} ${months[date.month - 1]} ${date.year}';
      } catch (e) {
        return '$tempatLahir, $tanggalLahir';
      }
    }
    return tanggalLahir;
  }
}