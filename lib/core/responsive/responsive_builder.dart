import 'package:flutter/material.dart';
import 'package:home_service/core/responsive/responsive_size.dart';

class ResponsiveBuilder extends StatelessWidget {
  final Widget child;
  ResponsiveBuilder({
    super.key,
    required this.child,
  }) {
    ResponsiveSize().init();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(ResponsiveSize().scaleText(context)),
      ),
      child: child,
    );
  }
}
