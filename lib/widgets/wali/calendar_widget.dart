import 'package:flutter/material.dart';
import '../../common/app_colors.dart';
import '../../provider/presensi_controller.dart';
import '../../models/presensi_model.dart';

class CalendarWidget extends StatelessWidget {
  final PresensiController controller;

  const CalendarWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final daysInMonth = DateUtils.getDaysInMonth(
      controller.currentMonth.year,
      controller.currentMonth.month,
    );

    return Column(
      children: [
        // HEADER BULAN
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: controller.prevMonth,
            ),
            Text(
              '${_monthName(controller.currentMonth.month).toUpperCase()} '
              '${controller.currentMonth.year}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: controller.nextMonth,
            ),
          ],
        ),
        const SizedBox(height: 16),

        // GRID TANGGAL
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: daysInMonth,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemBuilder: (_, index) {
            final day = index + 1;
            final date = DateTime(
              controller.currentMonth.year,
              controller.currentMonth.month,
              day,
            );

            final today = DateTime.now();
            final isFuture = date.isAfter(
              DateTime(today.year, today.month, today.day),
            );

            final presensi = controller.getPresensi(date);
            final isSelected =
                date.day == controller.selectedDate.day &&
                date.month == controller.selectedDate.month &&
                date.year == controller.selectedDate.year;

            Color? bgColor;
            if (presensi != null) {
              switch (presensi.status) {
                case PresensiStatus.hadir:
                  bgColor = AppColors.secondary;
                  break;
                case PresensiStatus.izin:
                  bgColor = AppColors.warning;
                  break;
                case PresensiStatus.sakit:
                  bgColor = AppColors.textSecondary;
                  break;
                case PresensiStatus.alfa:
                  bgColor = AppColors.error;
                  break;
              }
            }

            return GestureDetector(
              onTap: isFuture ? null : () => controller.selectDate(date),
              child: Opacity(
                opacity: isFuture ? 0.4 : 1,
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected && !isFuture
                        ? bgColor
                        : bgColor?.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$day',
                    style: TextStyle(
                      color: isFuture
                          ? AppColors.textSecondary
                          : bgColor != null
                          ? AppColors.white
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  String _monthName(int month) {
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return months[month - 1];
  }
}
