import 'package:flutter/material.dart';
import 'package:home_service/core/responsive/responsive_extensions.dart';
import 'package:home_service/core/theme/theme_extension.dart';

class LoginLine extends StatelessWidget {
  const LoginLine({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            height: context.w(1),
            width: double.infinity,
            color: context.appTheme.black,
          ),
        ),
        SizedBox(width: context.w(9)),
        const Text('OR'),
        SizedBox(width: context.w(9)),
        Expanded(
          child: Container(
            height: context.w(1),
            width: double.infinity,
            color: context.appTheme.black,
          ),
        )
      ],
    );
  }
}
