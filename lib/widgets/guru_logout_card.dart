import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpq_smart_project/view/login_page.dart';

import '../common/app_colors.dart';
import '../common/app_text_style.dart';
import '../provider/auth_provider.dart';
import '../widgets/logout_dialog.dart';

class GuruLogoutCard extends StatelessWidget {
  const GuruLogoutCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final result = await LogoutDialog.show(context);
        if (result == true) {
          context.read<AuthProvider>().logout();
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginPage()),
            (route) => false,
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.accent),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/Logout (1).png', height: 40),
            const SizedBox(height: 12),
            const Text('Keluar', style: AppTextStyle.menuTitle),
          ],
        ),
      ),
    );
  }
}
