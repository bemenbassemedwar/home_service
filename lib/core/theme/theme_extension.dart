import 'package:flutter/material.dart';
import 'package:home_service/core/theme/app_theme.dart';

extension ThemeExtension on BuildContext {
  AppTheme get appTheme => Theme.of(this).extension<AppTheme>()!;
}
