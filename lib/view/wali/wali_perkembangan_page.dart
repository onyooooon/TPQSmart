import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../common/app_colors.dart';
import '../../common/app_text_style.dart';
import '../../provider/perkembangan_controller.dart';
import '../../provider/auth_provider.dart';
import '../../widgets/date_picker_field.dart';
import '../../widgets/wali/perkembangan_section.dart';

class WaliPerkembanganPage extends StatefulWidget {
  const WaliPerkembanganPage({super.key});

  @override
  State<WaliPerkembanganPage> createState() => _WaliPerkembanganPageState();
}

class _WaliPerkembanganPageState extends State<WaliPerkembanganPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  void _loadData() {
    final auth = context.read<AuthProvider>();
    final controller = context.read<PerkembanganController>();
    
    if (auth.token != null) {
      controller.fetchPerkembangan(auth.token!, controller.selectedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // HEADER GRADIENT
          Container(
            height: 220,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.secondary, AppColors.primary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // CONTENT
          SafeArea(
            child: Column(
              children: [
                // APP BAR
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back_ios_new, color: AppColors.white),
                      ),
                      const SizedBox(width: 8),
                      const Text('Perkembangan', style: AppTextStyle.titleWhite),
                    ],
                  ),
                ),
                // DATE PICKER
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Consumer<PerkembanganController>(
                      builder: (_, controller, __) {
                        return DatePickerField(
                          date: controller.selectedDate,
                          onSelect: (date) {
                            controller.changeDate(date);
                            _loadData();
                          },
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // BODY CARD
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(top: 12),
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                    ),
                    child: Consumer<PerkembanganController>(
                      builder: (_, controller, __) {
                        // Loading State
                        if (controller.isLoading) {
                          return const Center(
                            child: CircularProgressIndicator(color: AppColors.primary),
                          );
                        }

                        // Error State
                        if (controller.errorMessage != null) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.info_outline,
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
                                  child: const Text(
                                    'Coba Lagi',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        // Empty State (No data)
                        final perkembangan = controller.getDataByDate(controller.selectedDate);
                        
                        if (perkembangan == null) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.assignment_outlined,
                                  size: 48,
                                  color: AppColors.textSecondary,
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'Belum ada data perkembangan\nuntuk tanggal ini',
                                  style: AppTextStyle.subtitle,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 16),
                                ElevatedButton(
                                  onPressed: _loadData,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                  ),
                                  child: const Text(
                                    'Refresh',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        // Success State - Display data
                        return SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              PerkembanganSection(
                                title: 'TILAWATI',
                                content: perkembangan.tilawatiDisplay,
                              ),
                              PerkembanganSection(
                                title: 'KEMAMPUAN',
                                content: perkembangan.kemampuan,
                              ),
                              PerkembanganSection(
                                title: 'HAFALAN',
                                content: perkembangan.hafalanDisplay,
                              ),
                              PerkembanganSection(
                                title: 'TATA KRAMA',
                                content: perkembangan.tataKrama,
                              ),
                              PerkembanganSection(
                                title: 'CATATAN',
                                content: perkembangan.catatan,
                              ),
                              if (perkembangan.dicatatOleh.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text(
                                  'Dicatat oleh: ${perkembangan.dicatatOleh}',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontStyle: FontStyle.italic,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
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
        ],
      ),
    );
  }
}