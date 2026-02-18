import 'package:flutter/material.dart';
import '../../common/app_colors.dart';
import '../../common/app_text_style.dart';

class PerkembanganSection extends StatelessWidget {
  final String title;
  final String content;

  const PerkembanganSection({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyle.menuTitle),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              content.isEmpty ? '-' : content,
              style: const TextStyle(
                fontSize: 13,
                height: 1.5,
                color: Color.fromARGB(255, 96, 96, 96),
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
