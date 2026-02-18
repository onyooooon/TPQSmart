import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

// Auth
import 'provider/auth_provider.dart';

// Guru Providers
import 'provider/guru_dashboard_provider.dart';
import 'provider/presensi_provider.dart';
import 'provider/student_profile_guru_controller.dart';
import 'provider/guru_progress_provider.dart';
import 'provider/evaluation_report_provider.dart';

// Wali (Orang Tua) Providers
import 'provider/wali_dashboard_provider.dart';
import 'provider/student_profile_controller.dart';
import 'provider/perkembangan_controller.dart';
import 'provider/presensi_controller.dart';

// Views
import 'view/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  
  runApp(
    MultiProvider(
      providers: [
        // ========== AUTH ==========
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        
        // ========== GURU PROVIDERS ==========
        ChangeNotifierProvider(create: (_) => GuruDashboardProvider()),
        ChangeNotifierProvider(create: (_) => PresensiProvider()),
        ChangeNotifierProvider(create: (_) => ProfileStudentController()),
        ChangeNotifierProvider(create: (_) => GuruProgressProvider()),
        ChangeNotifierProvider(create: (_) => EvaluationReportProvider()),
        
        // ========== WALI (ORANG TUA) PROVIDERS ==========
        ChangeNotifierProvider(create: (_) => WaliDashboardProvider()),
        ChangeNotifierProvider(create: (_) => StudentProfileController()),
        ChangeNotifierProvider(create: (_) => PerkembanganController()),
        ChangeNotifierProvider(create: (_) => PresensiController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TPQ Smart',
      theme: ThemeData(
        primarySwatch: Colors.green,
        fontFamily: 'Roboto',
      ),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('id', 'ID'),
        Locale('en', 'US'),
      ],
      locale: const Locale('id', 'ID'),
      home: const SplashScreen(),
    );
  }
}