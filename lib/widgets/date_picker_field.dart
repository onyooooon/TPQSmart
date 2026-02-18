import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../common/app_colors.dart';

class DatePickerField extends StatelessWidget {
  final DateTime date;
  final Function(DateTime) onSelect;

  const DatePickerField({required this.date, required this.onSelect, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: date,
          firstDate: DateTime(2020),
          lastDate: DateTime(2030),
          locale: const Locale('id', 'ID'),
        );
        if (picked != null) onSelect(picked);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.calendar_today, size: 14, color: AppColors.secondary),
            const SizedBox(width: 8),
            Text(
              DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(date),
              style: const TextStyle(fontSize: 11, color: AppColors.secondary),
            ),
          ],
        ),
      ),
    );
  }
}
