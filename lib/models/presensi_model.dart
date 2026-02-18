enum PresensiStatus {
  hadir,
  izin,
  sakit,
  alfa,
}

class PresensiModel {
  final DateTime date;
  final PresensiStatus status;
  final String? waktu;
  final String? keterangan;

  PresensiModel({
    required this.date,
    required this.status,
    this.waktu,
    this.keterangan,
  });

  factory PresensiModel.fromJson(Map<String, dynamic> json) {
    // ---- DATE ----
    DateTime parsedDate = DateTime.now();

    final rawDate = json['tanggal'] ?? json['date'];
    if (rawDate is String) {
      try {
        parsedDate = DateTime.parse(rawDate);
      } catch (_) {
        // biarin default
      }
    }

    // ---- STATUS ----
    final statusStr = (json['status'] ?? 'alfa').toString().toLowerCase();

    final PresensiStatus parsedStatus;
    switch (statusStr) {
      case 'hadir':
        parsedStatus = PresensiStatus.hadir;
        break;
      case 'izin':
        parsedStatus = PresensiStatus.izin;
        break;
      case 'sakit':
        parsedStatus = PresensiStatus.sakit;
        break;
      case 'alpha': // backend
      case 'alfa':  // backend
      default:
        parsedStatus = PresensiStatus.alfa;
    }

    return PresensiModel(
      date: parsedDate,
      status: parsedStatus,
      waktu: json['waktu']?.toString(),
      keterangan: json['keterangan']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tanggal': date.toIso8601String().split('T')[0],
      // PAKSA ke format backend
      'status': status == PresensiStatus.alfa ? 'alpha' : status.name,
      'waktu': waktu ?? '-',
      'keterangan': keterangan ?? '',
    };
  }

  String get statusDisplay {
    switch (status) {
      case PresensiStatus.hadir:
        return 'Hadir';
      case PresensiStatus.izin:
        return 'Izin';
      case PresensiStatus.sakit:
        return 'Sakit';
      case PresensiStatus.alfa:
        return 'Alfa';
    }
  }
}
