import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../common/app_colors.dart';
import '../../common/app_text_style.dart';
import '../../provider/presensi_controller.dart';
import '../../provider/auth_provider.dart';
import '../../widgets/wali/calendar_widget.dart';
import '../../widgets/wali/presensi_status_card.dart';

class WaliPresensiPage extends StatefulWidget {
  const WaliPresensiPage({super.key});

  @override
  State<WaliPresensiPage> createState() => _WaliPresensiPageState();
}

class _WaliPresensiPageState extends State<WaliPresensiPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  void _loadData() {
    final auth = context.read<AuthProvider>();
    final controller = context.read<PresensiController>();
    
    if (auth.token != null) {
      controller.fetchPresensi(auth.token!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ================= HEADER =================
            Container(
              height: 128,
              padding: const EdgeInsets.fromLTRB(8, 16, 16, 16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.secondary, AppColors.primary],
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 4),
                  const Text('Presensi', style: AppTextStyle.titleWhite),
                ],
              ),
            ),
            // ================= CONTENT PUTIH =================
            Expanded(
              child: Container(
                transform: Matrix4.translationValues(0, -16, 0),
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Consumer<PresensiController>(
                  builder: (_, controller, __) {
                    // Loading state
                    if (controller.isLoading) {
                      return const Center(
                        child: CircularProgressIndicator(color: AppColors.primary),
                      );
                    }

                    // Error state
                    if (controller.errorMessage != null) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.error_outline,
                              size: 48,
                              color: AppColors.textSecondary,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              controller.errorMessage!,
                              style: AppTextStyle.subtitle,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: _loadData,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                              ),
                              child: const Text('Coba Lagi',
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        ),
                      );
                    }

                    final presensi = controller.getPresensi(controller.selectedDate);

                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CalendarWidget(controller: controller),
                          const SizedBox(height: 28),
                          const Text('Keterangan', style: AppTextStyle.menuTitle),
                          const SizedBox(height: 12),
                          PresensiStatusCard(
                            date: controller.selectedDate.day,
                            status: presensi?.status,
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}