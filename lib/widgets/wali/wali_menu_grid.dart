import 'package:flutter/material.dart';
import 'wali_menu_card.dart';
import 'wali_logout_card.dart';
import '../../view/wali/wali_presensi_page.dart';
import '../../view/wali/student_profile_screen.dart';
import '../../view/wali/wali_perkembangan_page.dart';

class WaliMenuGrid extends StatelessWidget {
  const WaliMenuGrid({super.key});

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
          WaliMenuCard(
            image: 'assets/images/ic_assignment (1).png',
            title: 'Profil Siswa',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => StudentProfileScreen()),
              );
            },
          ),
          WaliMenuCard(
            image: 'assets/images/ic_calendra (1).png',
            title: 'Presensi',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WaliPresensiPage()),
              );
            },
          ),
          WaliMenuCard(
            image: 'assets/images/ic_results (1).png',
            title: 'Perkembangan',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WaliPerkembanganPage()),
              );
            },
          ),

          // Logout
          const WaliLogoutCard(),
        ],
      ),
    );
  }
}
