import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_service/core/responsive/responsive_builder.dart';
import 'package:home_service/core/router/router.dart';
import 'package:home_service/core/theme/light_app_them.dart';
import 'package:home_service/home/services/provider/dio_provider.dart';

void main() async {
  await DioProvider.init();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      child: MaterialApp.router(
        title: 'Onboarding Demo',
        routerConfig: appRouter,
        theme: LightAppThem().toThemeData(),
        themeMode: ThemeMode.light,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
