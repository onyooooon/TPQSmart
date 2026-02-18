import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../common/app_colors.dart';
import '../../../models/student_model.dart';
import '../../provider/presensi_provider.dart';

class StudentRow extends StatelessWidget {
  final Student student;

  const StudentRow({required this.student, super.key});

  @override
  Widget build(BuildContext context) {
    final presensi = Provider.of<PresensiProvider>(context, listen: false);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.border),
        ),
      ),
      child: Row(
        children: [
          SizedBox(width: 40, child: Center(child: Text(student.id.toString(), style: const TextStyle(fontSize: 12)))),
          Expanded(flex: 3, child: Text(student.name, style: const TextStyle(fontSize: 12))),
          _buildCheckbox(context, presensi, 'hadir'),
          _buildCheckbox(context, presensi, 'izin'),
          _buildCheckbox(context, presensi, 'sakit'),
          _buildCheckbox(context, presensi, 'alfa'),
        ],
      ),
    );
  }

  Widget _buildCheckbox(BuildContext context, PresensiProvider presensi, String type) {
    final isSelected = () {
      switch (type) {
        case 'hadir':
          return student.hadir;
        case 'izin':
          return student.izin;
        case 'sakit':
          return student.sakit;
        case 'alfa':
          return student.alfa;
        default:
          return false;
      }
    }();

    return SizedBox(
      width: 50,
      child: Center(
        child: GestureDetector(
          onTap: () => presensi.updateStudentStatus(student, type),
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: isSelected ? AppColors.primary : AppColors.border, width: 2),
              color: isSelected ? AppColors.primary : Colors.transparent,
            ),
            child: isSelected ? const Icon(Icons.check, size: 14, color: AppColors.white) : null,
          ),
        ),
      ),
    );
  }
}
