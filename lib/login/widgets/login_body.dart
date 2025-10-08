import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:home_service/core/responsive/responsive_extensions.dart';
import 'package:home_service/core/router/router.dart';
import 'package:home_service/core/router/routes.dart';
import 'package:home_service/core/theme/theme_extension.dart';
import 'package:home_service/login/provider/login_provider.dart';
import 'package:home_service/login/provider/login_state.dart';
import 'package:home_service/signup/signup_view.dart';
import 'package:queen_validators/queen_validators.dart';

class LoginBody extends ConsumerWidget {
  const LoginBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(loginProvider.notifier);
    final state = ref.watch(loginProvider);
    final isVisible = ref.watch(loginPasswordVisibleProvider);
    ref.listen(loginProvider, (prev, next) {
      if (next is LoginError) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(next.message)));
      } else if (state is LoginSuccess) {
        const HomeRoute().go(context);
      }
    });
    return Form(
      key: ref.watch(loginFormKeyProvider),
      child: Column(
        children: [
          const Text(
            'Enter your email and password to login',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          SizedBox(
            height: context.w(30),
          ),
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            controller: ref.watch(loginEmailControllerProvider),
            textAlign: TextAlign.start,
            decoration: InputDecoration(
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              hintText: 'please enter your email',
              prefixIcon: const Icon(Icons.email_outlined),
            ),
            textInputAction: TextInputAction.next,
            validator: qValidator([
              IsRequired("Please enter your email"),
              const IsEmail("Enter a valid email"),
            ]),
          ),
          SizedBox(
            height: context.h(16),
          ),
          TextFormField(
            keyboardType: TextInputType.visiblePassword,
            controller: ref.watch(loginPasswordNotifierProvider),
            textAlign: TextAlign.start,
            obscureText: !isVisible,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(context.w(12))),
              hintText: 'plaese enter your password',
              suffixIcon: IconButton(
                  onPressed: () {
                    ref.read(loginPasswordVisibleProvider.notifier).toggle();
                  },
                  icon: Icon((isVisible)
                      ? Icons.remove_red_eye
                      : Icons.visibility_off_rounded)),
              prefixIcon: const Icon(Icons.lock),
            ),
            //textInputAction: TextInputAction.next,

            validator: qValidator([
              IsRequired("Please enter your password"),
              MinLength(8, "Password must be at least 8 characters"),
            ]),
          ),
          GestureDetector(
            child: Padding(
              padding: EdgeInsets.all(context.w(8)),
              child: Container(
                alignment: Alignment.centerRight,
                child: const Text(
                  'Forgot password?',
                  style: TextStyle(
                    color: Color(0xff565656),
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            onTap: () {},
          ),
          SizedBox(
              width: context.w(327),
              height: context.h(56),
              child: TextButton(
                  onPressed: () {
                    provider.login();
                    // context.pushReplacement(AppRoutes.home);
                  },
                  style: ButtonStyle(
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.all(Radius.circular(context.w(10))),
                      ),
                    ),
                    backgroundColor: WidgetStatePropertyAll(
                      context.appTheme.primaryBlue,
                    ),
                  ),
                  child: state is LoginLoading
                      ? const CircularProgressIndicator()
                      : Text(
                          'Login',
                          style: TextStyle(
                              color: context.appTheme.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700),
                        ))),
          const SizedBox(
            height: 24,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'New to fixIt?',
                style: TextStyle(
                    color: context.appTheme.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w500),
              ),
              InkWell(
                onTap: () {
                  context.pushReplacement(AppRoutes.signup);
                },
                child: Text(
                  'Sign up now',
                  style: TextStyle(
                      color: context.appTheme.primaryBlue,
                      fontSize: 16,
                      fontWeight: FontWeight.w500),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
