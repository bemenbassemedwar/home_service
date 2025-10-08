import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_service/core/responsive/responsive_extensions.dart';
import 'package:home_service/core/theme/theme_extension.dart';
import 'package:home_service/login/widgets/icons_login.dart';
import 'package:home_service/login/widgets/login_body.dart';
import 'package:home_service/login/widgets/login_line.dart';

class LoginView extends ConsumerWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back),
        title: Image.asset(
          'assets/Logo.png',
          width: context.w(28),
          height: context.w(24),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
            padding: EdgeInsetsGeometry.symmetric(
                horizontal: context.w(24), vertical: context.w(36)),
            child: Column(
              children: [
                const LoginBody(),
                SizedBox(
                  height: context.h(32),
                ),
                const LoginLine(),
                SizedBox(
                  height: context.w(10),
                ),
                Text(
                  'Log in with',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                      color: context.appTheme.black),
                ),
                Padding(
                  padding: EdgeInsets.all(context.w(14)),
                  child: const IconsLogin(),
                )
              ],
            )),
      ),
    );
  }
}
