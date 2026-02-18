import 'package:flutter/material.dart';
import '../../common/app_colors.dart';
import '../../common/app_text_style.dart';
import '../../models/evaluation_model.dart';

void showEvaluationDetail(BuildContext context, EvaluationStudent student) {
  showDialog(
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 650),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ===== HEADER =====
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Perkembangan', style: AppTextStyle.menuTitle),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 18,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ===== CONTENT =====
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Avatar
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: AppColors.border,
                        backgroundImage: student.photo != null
                            ? AssetImage(student.photo!)
                            : null,
                      ),
                      const SizedBox(height: 12),

                      // Nama
                      Text(
                        '${student.name} - ${student.id.toString().padLeft(3, '0')}',
                        style: AppTextStyle.menuTitle,
                      ),

                      const SizedBox(height: 24),

                      _detailSection('TILAWATI', student.detail.tilawati),
                      _detailSection('KEMAMPUAN', student.detail.kemampuan),
                      _detailSection('HAFALAN', student.detail.hafalan),
                      _detailSection('TATA KRAMA', student.detail.tataKrama),
                      _detailSection(
                        'CATATAN',
                        student.detail.catatan,
                        isLast: true,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

Widget _detailSection(String title, String content, {bool isLast = false}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),
      const SizedBox(height: 6),
      Text(
        content,
        style: const TextStyle(
          fontSize: 13,
          height: 1.5,
          color: AppColors.textPrimary,
        ),
      ),
      if (!isLast) ...[
        const SizedBox(height: 14),
        const Divider(color: AppColors.border),
        const SizedBox(height: 14),
      ],
    ],
  );
}
