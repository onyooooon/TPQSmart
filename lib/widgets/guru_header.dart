import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../common/app_text_style.dart';
import '../provider/guru_dashboard_provider.dart';
import '../provider/auth_provider.dart';

class GuruHeader extends StatelessWidget {
  const GuruHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthProvider>();
    final dashboard = context.watch<GuruDashboardProvider>();

    // DEBUG INFO
    debugPrint('═══════════════════════════════════════');
    debugPrint('🎨 GURU HEADER RENDER');
    debugPrint('🔑 Token: ${auth.token}');
    debugPrint('⏳ Loading: ${dashboard.isLoading}');
    debugPrint('❌ Error: ${dashboard.errorMessage}');
    debugPrint('👋 Greeting: ${dashboard.greeting}');
    debugPrint('👤 Guru Data: ${dashboard.guruData}');
    debugPrint('═══════════════════════════════════════');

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
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(height: 16),
            Text(
              'Memuat data...',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.white, size: 48),
              const SizedBox(height: 16),
              Text(
                dashboard.errorMessage!,
                style: AppTextStyle.titleWhite,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  if (auth.token != null) {
                    dashboard.fetchDashboard(auth.token!);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF2F7D65),
                ),
                child: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    final guruData = dashboard.guruData;
    final fotoUrl = guruData?['foto']?.toString() ?? '';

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
          // Background Image (Optional)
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
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(); // Hide if image not found
                },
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
                    Text(
                      dashboard.greeting ?? 'Selamat Datang',
                      style: AppTextStyle.titleWhite,
                    ),
                    const SizedBox(height: 12),

                    Text(
                      guruData != null
                          ? guruData['nama'] ?? '-'
                          : 'Guru TPQ',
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
                        dashboard.tahunAjaran ?? '-',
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
                    backgroundImage: fotoUrl.isNotEmpty
                        ? NetworkImage(
                            'https://concordantly-scrobiculate-loyd.ngrok-free.dev/$fotoUrl',
                          ) as ImageProvider
                        : const AssetImage('assets/images/image (1).png'),
                    onBackgroundImageError: (exception, stackTrace) {
                      debugPrint('❌ Error loading image: $exception');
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
}