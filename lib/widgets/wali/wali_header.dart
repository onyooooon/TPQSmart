import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../common/app_text_style.dart';
import '../../provider/wali_dashboard_provider.dart';
import '../../service/api_service.dart';

class WaliHeader extends StatelessWidget {
  const WaliHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboard = context.watch<WaliDashboardProvider>();

    // ⏳ Loading state
    if (dashboard.isLoading) {
      return Container(
        height: 220,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6EC6A8), Color(0xFF2F7D65)],
          ),
        ),
        child: const CircularProgressIndicator(color: Colors.white),
      );
    }

    // ❌ Error state
    if (dashboard.errorMessage != null) {
      return Container(
        height: 220,
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6EC6A8), Color(0xFF2F7D65)],
          ),
        ),
        child: Center(
          child: Text(
            dashboard.errorMessage!,
            style: AppTextStyle.titleWhite,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    // ✅ Success state - extract data
    final siswa = dashboard.siswa;
    final greeting = dashboard.greeting ?? 'Halo, Orang Tua';
    final namaLengkap = siswa?['nama_lengkap'] ?? '-';
    final kelas = siswa?['kelas'] ?? '-';
    final foto = siswa?['foto'] ?? '';
    final tahunAjaran = dashboard.tahunAjaran ?? '-';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 40),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF6EC6A8), Color(0xFF2F7D65)],
        ),
      ),
      child: Stack(
        children: [
          // ===== BACKGROUND BINTANG =====
          Positioned(
            top: 110,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: 0.25,
              child: Image.asset(
                'assets/images/Group_8037 (1).png',
                height: 160,
                fit: BoxFit.contain,
              ),
            ),
          ),

          // ===== CONTENT =====
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== TEKS KIRI =====
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(greeting, style: AppTextStyle.titleWhite),
                    const SizedBox(height: 12),
                    Text(
                      'Kelas $kelas | $namaLengkap',
                      style: AppTextStyle.subtitleWhite,
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.22),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Text(
                        tahunAjaran,
                        style: AppTextStyle.subtitleWhite,
                      ),
                    ),
                  ],
                ),
              ),

              // ===== AVATAR KANAN =====
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: CircleAvatar(
                  radius: 34,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 32,
                    backgroundImage: _getImageProvider(foto),
                    onBackgroundImageError: (exception, stackTrace) {
                      debugPrint('❌ Error loading photo: $foto');
                      debugPrint('Exception: $exception');
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Helper method untuk mendapatkan ImageProvider yang tepat
  ImageProvider _getImageProvider(String foto) {
    // Jika foto kosong, gunakan default asset
    if (foto.isEmpty) {
      return const AssetImage('assets/images/image (1).png');
    }

    // Jika sudah full URL (http/https)
    if (foto.startsWith('http')) {
      return NetworkImage(foto);
    }

    // Jika path relatif, gunakan helper dari ApiService
    return NetworkImage(ApiService.getPhotoUrl(foto));
  }
}
