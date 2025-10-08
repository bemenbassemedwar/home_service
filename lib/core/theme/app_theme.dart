import 'package:flutter/material.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';
part 'app_theme.tailor.dart';

@TailorMixin()
class AppTheme extends ThemeExtension<AppTheme> with _$AppThemeTailorMixin {
  @override
  final Color primaryBlue;
  @override
  final Color white;
  @override
  final Color primarywhite;
  @override
  final Color black;

  AppTheme(
      {required this.primaryBlue,
      required this.white,
      required this.black,
      required this.primarywhite});

  ThemeData toThemeData() {
    return ThemeData(
      primaryColor: primaryBlue,
      extensions: <ThemeExtension<AppTheme>>[this],
    );
  }
}
