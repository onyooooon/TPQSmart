import 'package:flutter/material.dart';
import '../../models/profile_student_guru_model.dart';
import '../../common/app_text_style.dart';

class SiswaCard extends StatelessWidget {
  final Siswa siswa;
  final VoidCallback onTap;

  const SiswaCard({super.key, required this.siswa, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),

          // 🔹 LINE / BORDER
          border: Border.all(color: Colors.grey.shade300, width: 1),

          // 🔹 SHADOW (optional tapi bikin cakep)
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(siswa.foto),
              backgroundColor: Colors.grey.shade200,
            ),
            const SizedBox(height: 8),
            Text(
              siswa.nama,
              textAlign: TextAlign.center,
              style: AppTextStyle.menuTitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
