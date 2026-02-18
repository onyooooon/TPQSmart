import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../common/app_colors.dart';
import '../../common/app_text_style.dart';
import '../../provider/presensi_provider.dart';
import '../../provider/auth_provider.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/date_picker_field.dart';
import '../../widgets/success_dialog.dart';
import '../../widgets/notification_dialog.dart';
import '../../widgets/student_row.dart';
import '../../widgets/table_header.dart';

class GuruAttendanceScreen extends StatefulWidget {
  const GuruAttendanceScreen({super.key});

  @override
  State<GuruAttendanceScreen> createState() => _GuruAttendanceScreenState();
}

class _GuruAttendanceScreenState extends State<GuruAttendanceScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  void _loadData() {
    final auth = context.read<AuthProvider>();
    final presensi = context.read<PresensiProvider>();
    
    if (auth.token != null) {
      presensi.fetchPresensi(auth.token!, presensi.selectedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(child: _buildHeader(context)),
          Positioned(
            top: 160,
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildContent(context),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(36),
          topRight: Radius.circular(36),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Consumer<PresensiProvider>(
        builder: (context, presensi, _) {
          // Loading state
          if (presensi.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          // Error state
          if (presensi.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    presensi.errorMessage!,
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
          if (presensi.students.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.people_outline, size: 48, color: AppColors.textSecondary),
                  const SizedBox(height: 16),
                  const Text('Belum ada data siswa', style: AppTextStyle.subtitle),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadData,
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                    child: const Text('Refresh', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Daftar Siswa',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 15),
                const TableHeader(),
                ...presensi.students.map((s) => StudentRow(student: s)).toList(),
                const SizedBox(height: 20),
                _buildCheckAllButton(context, presensi),
                const SizedBox(height: 15),
                GradientButton(
                  text: 'Simpan Presensi',
                  onPressed: () => _savePresensi(context),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 220,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 32, 16, 12),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.secondary, AppColors.primary],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -20,
            right: -30,
            child: Image.asset('assets/images/Group_8037 (1).png', height: 140),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  const Text('Presensi', style: AppTextStyle.titleWhite),
                ],
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: Consumer<PresensiProvider>(
                  builder: (context, presensi, _) {
                    return DatePickerField(
                      date: presensi.selectedDate,
                      onSelect: (date) {
                        presensi.selectDate(date);
                        _loadData();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCheckAllButton(BuildContext context, PresensiProvider presensi) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: OutlinedButton(
        onPressed: presensi.toggleAllPresent,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: const BorderSide(color: Colors.grey),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              presensi.isAllPresent ? Icons.check_box : Icons.check_box_outline_blank,
              color: Colors.grey[700],
              size: 18,
            ),
            const SizedBox(width: 8),
            const Text(
              'Tandai semua hadir',
              style: TextStyle(
                color: Color.fromARGB(255, 97, 97, 97),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _savePresensi(BuildContext context) async {
    final auth = context.read<AuthProvider>();
    final presensi = context.read<PresensiProvider>();

    if (auth.token == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Token tidak ditemukan')),
      );
      return;
    }

    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    final success = await presensi.savePresensi(auth.token!);

    // Hide loading
    Navigator.pop(context);

    if (success) {
      _showSuccessDialog(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(presensi.errorMessage ?? 'Gagal menyimpan presensi')),
      );
    }
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => SuccessDialog(
        title: 'Presensi berhasil disimpan!',
        subtitle: 'Klik untuk mengirimkan pemberitahuan',
        actionText: 'Kirim pemberitahuan',
        onActionPressed: () {
          Navigator.of(context).pop();
          _showNotificationDialog(context);
        },
      ),
    );
  }

  void _showNotificationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const NotificationDialog(
        title: 'Notifikasi Terkirim',
        subtitle: 'Pemberitahuan kehadiran siswa terkirim',
      ),
    );
  }
}