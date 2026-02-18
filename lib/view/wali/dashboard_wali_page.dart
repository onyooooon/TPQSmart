import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/wali/wali_header.dart';
import '../../widgets/wali/wali_menu_grid.dart';
import '../../provider/auth_provider.dart';
import '../../provider/wali_dashboard_provider.dart';

class DashboardWaliPage extends StatefulWidget {
  const DashboardWaliPage({super.key});

  @override
  State<DashboardWaliPage> createState() => _DashboardWaliPageState();
}

class _DashboardWaliPageState extends State<DashboardWaliPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = context.read<AuthProvider>();
      final dashboard = context.read<WaliDashboardProvider>();

      if (auth.token != null) {
        debugPrint('🔥 FETCH DASHBOARD FIX, TOKEN = ${auth.token}');
        dashboard.fetchDashboard(auth.token!);
      } else {
        debugPrint('❌ TOKEN NULL DI DASHBOARD');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const WaliHeader(),
          Positioned.fill(
            top: 220,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: const WaliMenuGrid(),
            ),
          ),
        ],
      ),
    );
  }
}

