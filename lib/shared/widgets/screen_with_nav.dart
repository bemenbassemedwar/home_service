import 'package:flutter/material.dart';
import 'package:home_service/shared/widgets/app_bottom_nav.dart';

class ScreenWithNav extends StatelessWidget {
  final Widget child;
  const ScreenWithNav({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: const AppBottomNav(),
    );
  }
}
