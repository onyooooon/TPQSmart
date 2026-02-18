class PerkembanganModel {
  final int? id;
  final int? siswaId;
  final String tanggal;
  final String tilawati;
  final String halaman;
  final String kemampuan;
  final String hafalan;
  final String ayat;
  final String tataKrama;
  final String catatan;
  final String dicatatOleh;

  PerkembanganModel({
    this.id,
    this.siswaId,
    required this.tanggal,
    required this.tilawati,
    required this.halaman,
    required this.kemampuan,
    required this.hafalan,
    required this.ayat,
    required this.tataKrama,
    required this.catatan,
    required this.dicatatOleh,
  });

  factory PerkembanganModel.fromJson(Map<String, dynamic> json) {
    return PerkembanganModel(
      id: json['id'],
      siswaId: json['siswa_id'],
      tanggal: json['tanggal'] ?? '',
      tilawati: json['tilawati'] ?? '-',
      halaman: json['halaman'] ?? '-',
      kemampuan: json['kemampuan'] ?? '-',
      hafalan: json['hafalan'] ?? '-',
      ayat: json['ayat'] ?? '-',
      tataKrama: json['tata_krama'] ?? '-',
      catatan: json['catatan'] ?? '-',
      dicatatOleh: json['dicatat_oleh'] ?? '',
    );
  }

  /// GETTER TAMBAHAN (UNTUK UI)
  String get tilawatiDisplay {
    if (halaman.isEmpty || halaman == '-') {
      return tilawati;
    }
    return '$tilawati - $halaman';
  }

  String get hafalanDisplay {
    if (ayat.isEmpty || ayat == '-') {
      return hafalan;
    }
    return '$hafalan ($ayat)';
  }
}