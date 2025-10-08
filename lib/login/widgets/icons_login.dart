import 'package:flutter/material.dart';
import 'package:home_service/core/theme/theme_extension.dart';

class IconsLogin extends StatefulWidget {
  const IconsLogin({super.key});

  @override
  State<IconsLogin> createState() => _IconsLoginState();
}

class _IconsLoginState extends State<IconsLogin> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 155,
          height: 56,
          color: context.appTheme.white,
          child: GestureDetector(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/Google svg.png'),
                const SizedBox(
                  width: 12,
                ),
                const Text(
                  'Google',
                  style: TextStyle(
                      color: Color(0xff000000),
                      fontSize: 16,
                      fontWeight: FontWeight.w700),
                )
              ],
            ),
          ),
        ),
        const Spacer(),
        Container(
          width: 155,
          height: 56,
          color: context.appTheme.white,
          child: GestureDetector(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/Facebook svg.png'),
                const SizedBox(
                  width: 12,
                ),
                const Text(
                  'Facebook',
                  style: TextStyle(
                      color: Color(0xff000000),
                      fontSize: 16,
                      fontWeight: FontWeight.w700),
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
