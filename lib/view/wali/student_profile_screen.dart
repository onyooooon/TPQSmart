import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/student_profile_controller.dart';
import '../../provider/auth_provider.dart';
import '../../common/app_colors.dart';
import '../../common/app_text_style.dart';
import '../../service/api_service.dart';

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({super.key});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  void _loadData() {
    final auth = context.read<AuthProvider>();
    final controller = context.read<StudentProfileController>();
    
    if (auth.token != null) {
      controller.fetchProfile(auth.token!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // HEADER
          Container(
            height: 260,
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
                      const Text('Profile', style: AppTextStyle.titleWhite),
                    ],
                  ),
                ),
                // BODY
                Expanded(
                  child: Consumer<StudentProfileController>(
                    builder: (context, controller, _) {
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
                                child: const Text(
                                  'Coba Lagi',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      // Empty/Null State
                      final profile = controller.getProfile();
                      
                      if (profile == null) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.person_outline,
                                size: 48,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Data profil tidak ditemukan',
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

                      // Success State - Display profile
                      return SingleChildScrollView(
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // CARD
                            Container(
                              margin: const EdgeInsets.only(top: 60, bottom: 24),
                              padding: const EdgeInsets.fromLTRB(16, 80, 16, 24),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Center(
                                    child: Text(
                                      profile.name,
                                      style: AppTextStyle.title,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  _item('ID Siswa', profile.id),
                                  _item('Jenis Kelamin', profile.gender),
                                  _item('Tanggal Lahir', profile.birthPlaceDate),
                                  _item('Umur', profile.age),
                                  _item('Nama Orang Tua', profile.parentName),
                                  _item('No. Handphone', profile.phone),
                                  _item('Alamat', profile.address),
                                ],
                              ),
                            ),
                            // AVATAR (KELUAR CARD)
                            Positioned(
                              top: 0,
                              left: 0,
                              right: 0,
                              child: Center(
                                child: CircleAvatar(
                                  radius: 55,
                                  backgroundColor: AppColors.white,
                                  child: CircleAvatar(
                                    radius: 50,
                                    backgroundImage: _getImageProvider(profile.photo),
                                    onBackgroundImageError: (_, __) {
                                      debugPrint('Error loading image: ${profile.photo}');
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyle.subtitle),
          const SizedBox(height: 4),
          Text(
            value.isEmpty ? '-' : value,
            style: AppTextStyle.menuTitle,
          ),
        ],
      ),
    );
  }

  ImageProvider _getImageProvider(String photo) {
    // Cek apakah foto dari API atau asset
    if (photo.isEmpty) {
      return const AssetImage('assets/images/image (2).png');
    }
    
    if (photo.startsWith('http')) {
      return NetworkImage(photo);
    } else if (photo.startsWith('photos/')) {
      return NetworkImage(ApiService.getPhotoUrl(photo));
    } else if (photo.startsWith('assets/')) {
      return AssetImage(photo);
    } else {
      // Default fallback
      return const AssetImage('assets/images/image (2).png');
    }
  }
}