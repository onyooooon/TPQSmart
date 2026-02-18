import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../common/app_colors.dart';
import '../../common/app_text_style.dart';
import '../../provider/auth_provider.dart';
import 'package:tpq_smart_project/widgets/logout_dialog.dart';
import '../../view/login_page.dart';
import '../../provider/wali_dashboard_provider.dart';

class WaliLogoutCard extends StatelessWidget {
  const WaliLogoutCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final result = await LogoutDialog.show(context);
        if (result == true) {
          context.read<AuthProvider>().logout();
          context.read<WaliDashboardProvider>().reset();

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
