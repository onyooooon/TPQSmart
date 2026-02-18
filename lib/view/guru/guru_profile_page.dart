import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/student_profile_guru_controller.dart';
import '../../provider/auth_provider.dart';
import '../../common/app_colors.dart';
import '../../common/app_text_style.dart';
import '../../widgets/guru/card_student_profile.dart';
import '../../widgets/guru/student_detail_sheet.dart';

class ProfileStudentPage extends StatefulWidget {
  const ProfileStudentPage({super.key});

  @override
  State<ProfileStudentPage> createState() => _ProfileStudentPageState();
}

class _ProfileStudentPageState extends State<ProfileStudentPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  void _loadData() {
    final auth = context.read<AuthProvider>();
    final controller = context.read<ProfileStudentController>();

    debugPrint('🔄 Loading student data...');
    debugPrint('🔑 Auth Token: ${auth.token}');
    debugPrint('👤 Auth Role: ${auth.role}');

    if (auth.token != null) {
      controller.fetchSiswaList(auth.token!);
    } else {
      debugPrint('❌ Token is null!');
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProfileStudentController>();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [AppColors.secondary, AppColors.primary],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // APP BAR CUSTOM
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: const [
                    BackButton(color: Colors.white),
                    SizedBox(width: 8),
                    Text('Profil Siswa', style: AppTextStyle.titleWhite),
                  ],
                ),
              ),
              // SEARCH BAR
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: controller.searchController,
                  decoration: InputDecoration(
                    hintText: 'Search',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              // CONTENT
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  child: _buildContent(controller),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(ProfileStudentController controller) {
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
            const Icon(Icons.error_outline, size: 48, color: AppColors.error),
            const SizedBox(height: 16),
            Text(
              'Error:',
              style: AppTextStyle.menuTitle.copyWith(color: AppColors.error),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                controller.errorMessage!,
                style: AppTextStyle.subtitle,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _loadData,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            // DEBUG INFO
            TextButton(
              onPressed: () {
                final auth = context.read<AuthProvider>();
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Debug Info'),
                    content: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Token: ${auth.token ?? "NULL"}'),
                          Text('Role: ${auth.role ?? "NULL"}'),
                          Text('All Siswa: ${controller.allSiswa.length}'),
                          Text('Filtered: ${controller.filteredSiswa.length}'),
                          Text('Error: ${controller.errorMessage ?? "None"}'),
                        ],
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Show Debug Info'),
            ),
          ],
        ),
      );
    }

    // Empty State
    if (controller.filteredSiswa.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.people_outline,
              size: 48,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: 16),
            Text(
              controller.searchController.text.isEmpty
                  ? 'Belum ada data siswa'
                  : 'Siswa tidak ditemukan',
              style: AppTextStyle.subtitle,
            ),
            const SizedBox(height: 8),
            Text(
              'Total di database: ${controller.allSiswa.length}',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _loadData,
              icon: const Icon(Icons.refresh),
              label: const Text('Refresh'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      );
    }

    // Success State - Grid View
    return Column(
      children: [
        // Info header
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total: ${controller.filteredSiswa.length} siswa',
                style: AppTextStyle.menuTitle,
              ),
              IconButton(
                icon: const Icon(Icons.refresh, color: AppColors.primary),
                onPressed: _loadData,
              ),
            ],
          ),
        ),
        // Grid
        Expanded(
          child: GridView.builder(
            itemCount: controller.filteredSiswa.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (_, i) {
              final siswa = controller.filteredSiswa[i];
              return SiswaCard(
                siswa: siswa,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => SiswaDetailDialog(siswa: siswa),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
