import 'package:flutter/material.dart';
import '../common/app_text_style.dart';
// import '../common/app_colors.dart';

class GuruMenuHeader extends StatelessWidget {
  final String title;
  final Widget? bottomContent;

  const GuruMenuHeader({
    super.key,
    required this.title,
    this.bottomContent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 52, 16, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF6EC6A8), Color(0xFF2F7D65)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // BAR ATAS
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              Text(title, style: AppTextStyle.titleWhite),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.logout, color: Colors.white),
                onPressed: () {}, // nanti sambung logout
              ),
            ],
          ),

          // SLOT DINAMIS (INI KUNCINYA)
          if (bottomContent != null) ...[
            const SizedBox(height: 12),
            bottomContent!,
          ],
        ],
      ),
    );
  }
}
