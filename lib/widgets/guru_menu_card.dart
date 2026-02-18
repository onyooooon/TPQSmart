import 'package:flutter/material.dart';
import '../../../common/app_colors.dart';
import '../../../common/app_text_style.dart';
// import '../view/guru/guru_attendance_screen.dart';


class GuruMenuCard extends StatelessWidget {
  final String image;
  final String title;
  final VoidCallback? onTap; // ⬅️ FIX

  const GuruMenuCard({
    super.key,
    required this.image,
    required this.title,
    this.onTap, // ⬅️ FIX
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // ⬅️ AMAN
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(image, height: 40),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyle.menuTitle,
            ),
          ],
        ),
      ),
    );
  }
}
