import 'package:flutter/material.dart';
import '../../common/app_colors.dart';
import '../../common/app_text_style.dart';
import '../../models/presensi_model.dart';

class PresensiStatusCard extends StatelessWidget {
  final PresensiStatus? status;
  final int date;

  const PresensiStatusCard({super.key, required this.date, this.status});

  @override
  Widget build(BuildContext context) {
    if (status == null) {
      return const Text(
        'Tidak ada data presensi',
        style: AppTextStyle.subtitle,
      );
    }

    late Color borderColor;
    late String text;

    switch (status!) {
      case PresensiStatus.hadir:
        borderColor = AppColors.success;
        text = 'HADIR';
        break;
      case PresensiStatus.izin:
        borderColor = AppColors.warning;
        text = 'IZIN';
        break;
      case PresensiStatus.sakit:
        borderColor = AppColors.textSecondary;
        text = 'SAKIT';
        break;
      case PresensiStatus.alfa:
        borderColor = AppColors.error;
        text = 'ALFA';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text, style: AppTextStyle.menuTitle),
          CircleAvatar(
            radius: 14,
            backgroundColor: borderColor,
            child: Text(
              '$date',
              style: const TextStyle(color: AppColors.white, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
