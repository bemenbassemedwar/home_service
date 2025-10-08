import 'package:flutter/material.dart';
import 'package:home_service/core/theme/theme_extension.dart';

class SignupLine extends StatelessWidget {
  const SignupLine({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          height: 1,
          width: 160,
          color: context.appTheme.black,
        ),
        const Text('OR'),
        Container(
          height: 1,
          width: 160,
          color: context.appTheme.black,
        )
      ],
    );
  }
}
