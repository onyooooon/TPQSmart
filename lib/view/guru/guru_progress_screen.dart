import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../common/app_colors.dart';
import '../../common/app_text_style.dart';
import '../../provider/guru_progress_provider.dart';
import '../../provider/auth_provider.dart';
import '../../widgets/guru/progress_form_sheet.dart';
import '../../models/student_progress_model.dart';

class GuruProgressScreen extends StatefulWidget {
  const GuruProgressScreen({super.key});

  @override
  State<GuruProgressScreen> createState() => _GuruProgressScreenState();
}

class _GuruProgressScreenState extends State<GuruProgressScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  void _loadData() {
    final auth = context.read<AuthProvider>();
    final progress = context.read<GuruProgressProvider>();
    
    if (auth.token != null) {
      progress.fetchPerkembangan(auth.token!, progress.selectedDate);
    }
  }

  void _selectDate(BuildContext context) async {
    final progress = context.read<GuruProgressProvider>();
    
    final picked = await showDatePicker(
      context: context,
      initialDate: progress.selectedDate,
      firstDate: DateTime(2022),
      lastDate: DateTime(2030),
      locale: const Locale('id', 'ID'),
    );
    
    if (picked != null) {
      progress.setDate(picked);
      _loadData();
    }
  }

  void _openProgressForm(StudentProgress student) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => ProgressFormSheet(
        student: student,
        onSave: (data) async {
          // Panggil API untuk save
          final auth = context.read<AuthProvider>();
          final progress = context.read<GuruProgressProvider>();
          
          if (auth.token == null) {
            Navigator.pop(ctx);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Token tidak ditemukan')),
            );
            return;
          }

          // Show loading
          showDialog(
            context: ctx,
            barrierDismissible: false,
            builder: (_) => const Center(
              child: CircularProgressIndicator(),
            ),
          );

          final success = await progress.saveProgress(
            auth.token!,
            student,
            data,
          );

          // Hide loading
          Navigator.pop(ctx);

          if (success) {
            // Tutup bottom sheet
            Navigator.pop(ctx);
            
            // Show success message
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Perkembangan berhasil disimpan'),
                  backgroundColor: AppColors.success,
                ),
              );
            }
          } else {
            // Show error
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    progress.errorMessage ?? 'Gagal menyimpan perkembangan',
                  ),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          // ===== HEADER GRADIENT =====
          Container(
            height: 170,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [AppColors.secondary, AppColors.primary],
              ),
            ),
          ),
          // ===== CONTENT =====
          Column(
            children: [
              const SizedBox(height: 130),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  child: Consumer<GuruProgressProvider>(
                    builder: (context, progress, _) {
                      // Loading state
                      if (progress.isLoading) {
                        return const Center(
                          child: CircularProgressIndicator(color: AppColors.primary),
                        );
                      }

                      // Error state
                      if (progress.errorMessage != null) {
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
                                progress.errorMessage!,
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

                      // Empty state
                      if (progress.filteredStudents.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.people_outline,
                                  size: 48, color: AppColors.textSecondary),
                              const SizedBox(height: 16),
                              const Text('Belum ada data siswa',
                                  style: AppTextStyle.subtitle),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: _loadData,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                ),
                                child: const Text('Refresh',
                                    style: TextStyle(color: Colors.white)),
                              ),
                            ],
                          ),
                        );
                      }

                      // Success - List siswa
                      return ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
                        itemCount: progress.filteredStudents.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final student = progress.filteredStudents[index];
                          return ListTile(
                            dense: true,
                            title: Text(student.name, style: AppTextStyle.menuTitle),
                            subtitle: Text(
                              student.hasProgress ? 'Sudah diisi' : 'Belum diisi',
                              style: TextStyle(
                                fontSize: 12,
                                color: student.hasProgress
                                    ? AppColors.success
                                    : AppColors.error,
                              ),
                            ),
                            trailing: TextButton(
                              onPressed: () => _openProgressForm(student),
                              child: Text(
                                student.hasProgress ? '[ Edit ]' : '[ Isi Detail ]',
                                style: AppTextStyle.link.copyWith(fontSize: 12),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          // ===== HEADER CONTENT =====
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Consumer<GuruProgressProvider>(
                builder: (context, progress, _) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back, color: Colors.white),
                          ),
                          const SizedBox(width: 4),
                          const Text('Perkembangan', style: AppTextStyle.titleWhite),
                        ],
                      ),
                      GestureDetector(
                        onTap: () => _selectDate(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            DateFormat('EEEE, d MMM yyyy', 'id_ID')
                                .format(progress.selectedDate),
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}