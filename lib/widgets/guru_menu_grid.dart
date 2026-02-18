import 'package:flutter/material.dart';
import 'guru_menu_card.dart';
import 'guru_logout_card.dart';
import '../view/guru/guru_attendance_screen.dart';
import '../view/guru/guru_profile_page.dart';
import '../view/guru/guru_evaluation_report_screen.dart';
import '../view/guru/guru_progress_screen.dart';

// GuruEvaluationReportScreen
class GuruMenuGrid extends StatelessWidget {
  const GuruMenuGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: GridView(
        physics: const BouncingScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1,
        ),
        children: [
          GuruMenuCard(
            image: 'assets/images/ic_calendra (1).png',
            title: 'Presensi',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const GuruAttendanceScreen()),
              );
            },
          ),
          GuruMenuCard(
            image: 'assets/images/ic_assignment (1).png',
            title: 'Profil Siswa',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileStudentPage()),
              );
            },
          ),
          GuruMenuCard(
            image: 'assets/images/ic_results (1).png',
            title: 'Perkembangan',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const GuruProgressScreen()),
              );
            },
          ),
          GuruMenuCard(
            image: 'assets/images/Folder (1).png',
            title: 'Rekap Evaluasi',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const GuruEvaluationReportScreen(),
                ),
              );
            },
          ),

          //LOGOUT CENTER
          GridTile(
            child: Center(
              child: SizedBox(
                width: MediaQuery.of(context).size.width / 2 - 28,
                child: const GuruLogoutCard(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
