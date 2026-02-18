import 'package:flutter/material.dart';
import '../../models/profile_student_guru_model.dart';
import '../../common/app_text_style.dart';
import '../../service/api_service.dart';

class SiswaDetailDialog extends StatelessWidget {
  final Siswa siswa;

  const SiswaDetailDialog({super.key, required this.siswa});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 35,
                backgroundImage: _getImageProvider(siswa.foto),
                onBackgroundImageError: (_, __) {
                  debugPrint('Error loading image: ${siswa.foto}');
                },
              ),
              const SizedBox(height: 12),
              const Text('Biodata Siswa', style: AppTextStyle.title),
              const SizedBox(height: 12),

              _item('Nama', siswa.nama),
              _item('NIS', siswa.nis),
              _item('Kelas', siswa.kelas),
              _item('Jenis Kelamin', siswa.gender),
              _item('Tanggal Lahir', siswa.tanggalLahirDisplay),
              _item('Umur', '${siswa.umur} Tahun'),
              _item('Nama Orang Tua', siswa.namaOrtu),
              _item('Nomor WA Ortu', siswa.waOrtu),
              _item('Alamat', siswa.alamat),

              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(': ${value.isEmpty ? "-" : value}'),
          ),
        ],
      ),
    );
  }

  ImageProvider _getImageProvider(String foto) {
    if (foto.startsWith('http')) {
      return NetworkImage(foto);
    } else if (foto.startsWith('photos/')) {
      return NetworkImage(ApiService.getPhotoUrl(foto));
    } else if (foto.startsWith('assets/')) {
      return AssetImage(foto);
    } else {
      return const AssetImage('assets/images/image (1).png');
    }
  }
}