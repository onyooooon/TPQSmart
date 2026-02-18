import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../common/app_colors.dart';
import 'package:tpq_smart_project/widgets/star_painter.dart';
import 'package:tpq_smart_project/view/login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  late AnimationController _starController;

  final int numberOfStars = 18;
  final math.Random random = math.Random();
  List<Offset> starPositions = [];
  List<double> starSizes = [];

  @override
  void initState() {
    super.initState();

    _fadeController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..forward();

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );

    _scaleController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..forward();

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOutBack),
    );

    _starController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat(reverse: true);

    for (int i = 0; i < numberOfStars; i++) {
      starPositions.add(Offset(random.nextDouble(), random.nextDouble()));
      starSizes.add(random.nextDouble() * 2 + 1);
    }

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginPage()),
      );
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _starController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              AppColors.secondary,
              AppColors.primary,
            ],
          ),
        ),
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: _starController,
              builder: (_, __) {
                return CustomPaint(
                  size: MediaQuery.of(context).size,
                  painter: StarPainter(
                    stars: starPositions,
                    sizes: starSizes,
                    progress: _starController.value,
                  ),
                );
              },
            ),
            Center(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: Image.asset(
                    'assets/images/logo_tpq.png',
                    width: 240,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
