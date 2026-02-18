class StudentProgress {
  final int id;
  final String name;
  bool hasProgress;
  String status;
  ProgressData? data;

  StudentProgress({
    required this.id,
    required this.name,
    this.hasProgress = false,
    this.status = '',
    this.data,
  });

  /// Helper untuk bikin student tanpa progress
  factory StudentProgress.empty({required int id, required String name}) {
    return StudentProgress(
      id: id,
      name: name,
      hasProgress: false,
      status: 'Belum diisi',
      data: null,
    );
  }

  /// Copy helper (penting buat edit data)
  StudentProgress copyWith({
    bool? hasProgress,
    String? status,
    ProgressData? data,
  }) {
    return StudentProgress(
      id: id,
      name: name,
      hasProgress: hasProgress ?? this.hasProgress,
      status: status ?? this.status,
      data: data ?? this.data,
    );
  }
}

class ProgressData {
  String tilawati;
  String kemampuan;
  String hafalan;
  String tataKrama;
  String catatan;

  ProgressData({
    required this.tilawati,
    required this.kemampuan,
    required this.hafalan,
    required this.tataKrama,
    required this.catatan,
  });

  /// Validasi minimal (buat tombol Simpan)
  bool get isValid {
    return tilawati.isNotEmpty && kemampuan.isNotEmpty;
  }

  ProgressData copyWith({
    String? tilawati,
    String? kemampuan,
    String? hafalan,
    String? tataKrama,
    String? catatan,
  }) {
    return ProgressData(
      tilawati: tilawati ?? this.tilawati,
      kemampuan: kemampuan ?? this.kemampuan,
      hafalan: hafalan ?? this.hafalan,
      tataKrama: tataKrama ?? this.tataKrama,
      catatan: catatan ?? this.catatan,
    );
  }
}
