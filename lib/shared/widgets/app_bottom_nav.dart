import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:home_service/core/theme/theme_extension.dart';
import 'package:home_service/core/router/router.dart'; // عشان نستخدم الـ routes المولدة

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).fullPath;

    final currentIndex = switch (path) {
      '/home' => 0,
      '/city' => 1,
      '/order' => 2,
      '/profile' => 3,
      _ => 0, // fallback to Home
    };

    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      onTap: (index) {
        switch (index) {
          case 0:
            const HomeRoute().go(context);
            break;
          case 1:
            const CityRoute().go(context);
            break;
          case 2:
            const OrderRoute().go(context);
            break;
          case 3:
            const ProfileRoute().go(context);
            break;
        }
      },
      selectedItemColor: Colors.blue,
      items: [
        BottomNavigationBarItem(
          icon: Image.asset(
            'assets/Vector.png',
            color: currentIndex == 0 ? context.appTheme.primaryBlue : null,
          ),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(
            'assets/InventoryMajor (1) 1.png',
            color: currentIndex == 1 ? context.appTheme.primaryBlue : null,
          ),
          label: 'City',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(
            'assets/OrdersMajor 1.png',
            color: currentIndex == 2 ? context.appTheme.primaryBlue : null,
          ),
          label: 'Order',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
