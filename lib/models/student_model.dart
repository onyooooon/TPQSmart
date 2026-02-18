class Student {
  final int id; // siswa_id dari database
  final String name;
  final String? nis;
  bool hadir;
  bool izin;
  bool sakit;
  bool alfa;

  Student({
    required this.id,
    required this.name,
    this.nis,
    this.hadir = false,
    this.izin = false,
    this.sakit = false,
    this.alfa = false,
  });

  void resetStatus() {
    hadir = false;
    izin = false;
    sakit = false;
    alfa = false;
  }

  void setStatus(String type) {
    resetStatus();
    switch (type) {
      case 'hadir':
        hadir = true;
        break;
      case 'izin':
        izin = true;
        break;
      case 'sakit':
        sakit = true;
        break;
      case 'alfa':
      case 'alpha':
        alfa = true;
        break;
    }
  }

  String get currentStatus {
    if (hadir) return 'hadir';
    if (izin) return 'izin';
    if (sakit) return 'sakit';
    if (alfa) return 'alpha';
    return '';
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] ?? json['siswa_id'] ?? 0,
      name: json['nama_lengkap'] ?? json['name'] ?? '',
      nis: json['nis']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'siswa_id': id,
      'nama_lengkap': name,
      'nis': nis,
      'status': currentStatus,
    };
  }
}