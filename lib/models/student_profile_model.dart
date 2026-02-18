class StudentProfile {
  final String id;
  final String name;
  final String gender;
  final String birthPlaceDate;
  final String age;
  final String parentName;
  final String phone;
  final String address;
  final String photo;

  StudentProfile({
    required this.id,
    required this.name,
    required this.gender,
    required this.birthPlaceDate,
    required this.age,
    required this.parentName,
    required this.phone,
    required this.address,
    required this.photo,
  });

  factory StudentProfile.fromJson(Map<String, dynamic> json) {
    return StudentProfile(
      id: json['id_siswa']?.toString() ?? '',
      name: json['nama_lengkap'] ?? '',
      gender: json['jenis_kelamin'] ?? '',
      birthPlaceDate: json['tanggal_lahir'] ?? '',
      age: json['umur'] ?? '',
      parentName: json['nama_orang_tua'] ?? '',
      phone: json['no_handphone'] ?? '',
      address: json['alamat'] ?? '',
      photo: json['foto'] ?? '',
    );
  }
}
