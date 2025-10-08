import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:home_service/core/responsive/responsive_extensions.dart';
import 'package:home_service/core/theme/theme_extension.dart';
import 'package:home_service/login/login_view.dart';
import 'package:home_service/login/widgets/icons_login.dart';
import 'package:home_service/signup/widgets/signup_body.dart';
import 'package:home_service/signup/widgets/signup_line.dart';

class SignupView extends ConsumerWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          child: const Icon(Icons.arrow_back),
          onTap: () {
            context.pop();
          },
        ),
        title: Image.asset(
          'assets/Logo.png',
          width: context.w(28),
          height: context.w(24),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
            padding: EdgeInsets.fromLTRB(context.w(24.5), context.w(36.5),
                context.w(24.5), context.w(36)),
            child: Column(
              children: [
                const SignupBody(),
                SizedBox(
                  height: context.w(32),
                ),
                const SignupLine(),
                SizedBox(
                  height: context.w(10),
                ),
                Text(
                  'Sign up with',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                      color: context.appTheme.black),
                ),
                const Padding(
                  padding: EdgeInsets.all(14.0),
                  child: IconsLogin(),
                )
              ],
            )),
      ),
    );
  }
}
