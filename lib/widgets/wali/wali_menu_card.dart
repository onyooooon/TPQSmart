import 'package:flutter/material.dart';
import '../../common/app_colors.dart';
import '../../common/app_text_style.dart';

class WaliMenuCard extends StatelessWidget {
  final String image;
  final String title;
  final VoidCallback? onTap;

  const WaliMenuCard({
    super.key,
    required this.image,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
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
