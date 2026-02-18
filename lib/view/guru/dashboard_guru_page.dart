import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/guru_header.dart';
import '../../widgets/guru_menu_grid.dart';
import '../../provider/auth_provider.dart';
import '../../provider/guru_dashboard_provider.dart';

class DashboardGuruPage extends StatefulWidget {
  const DashboardGuruPage({super.key});

  @override
  State<DashboardGuruPage> createState() => _DashboardGuruPageState();
}

class _DashboardGuruPageState extends State<DashboardGuruPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  void _loadData() {
    final auth = context.read<AuthProvider>();
    final dashboard = context.read<GuruDashboardProvider>();
    
    if (auth.token != null) {
      debugPrint('FETCH GURU DASHBOARD, TOKEN = ${auth.token}');
      dashboard.fetchDashboard(auth.token!);
    } else {
      debugPrint('TOKEN NULL DI DASHBOARD GURU');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const GuruHeader(),
          Positioned.fill(
            top: 220,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
              ),
              child: const GuruMenuGrid(),
            ),
          ),
        ],
      ),
    );
  }
}