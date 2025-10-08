import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:home_service/core/router/router.dart';
import 'package:home_service/core/router/routes.dart';
import 'package:home_service/core/theme/theme_extension.dart';
import 'package:home_service/intro/onBoarding/page/onBoarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // getUser();

    Future.delayed(const Duration(seconds: 6), () {
      if (mounted) const LoginRoute().go(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: const AlignmentDirectional(0.8, 0.6),
            end: const AlignmentDirectional(-0.8, -0.6), // approx 121 degrees
            colors: [
              context.appTheme.white, // White
              context.appTheme.primaryBlue // Blue
            ],
            stops: const [0.0276, 1.0], // 2.76% and 100%
            transform: const GradientRotation(
                121.12 * (3.14159265 / 180)), // Convert degrees to radians
          ),
        ),
        child: Center(child: Image.asset('assets/Logo.png')),
      ),
    );
  }
}
