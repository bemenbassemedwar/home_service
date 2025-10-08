import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:home_service/core/responsive/responsive_extensions.dart';
import 'package:home_service/core/router/router.dart';
import 'package:home_service/core/router/routes.dart';
import 'package:home_service/core/theme/theme_extension.dart';
import 'package:home_service/login/login_view.dart';
import 'package:home_service/signup/provider/signup_provider.dart';
import 'package:home_service/signup/provider/signup_state.dart';
import 'package:home_service/signup/signup_view.dart';
import 'package:home_service/verify/email_verify.dart';
import 'package:queen_validators/queen_validators.dart';

class SignupBody extends ConsumerWidget {
  const SignupBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(signupProvider.notifier);
    final state = ref.watch(signupProvider);
    var isVisible = ref.watch(signupPasswordVisibleProvider);
    var isChecked = ref.watch(signupCheckProvider);

    ref.listen(signupProvider, (prev, next) {
      if (next is SignupError) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(next.message)));
      } else if (state is SignupSuccess) {
        const LoginRoute().go(context);
      }
    });
    return Form(
      key: ref.watch(signupFormKeyProvider),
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
            controller: ref.watch(signupNameControllerProvider),
            textAlign: TextAlign.start,
            decoration: InputDecoration(
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              hintText: 'please enter your name',
              prefixIcon: const Icon(Icons.person_2_outlined),
            ),
            textInputAction: TextInputAction.next,
            validator: qValidator([
              IsRequired('please enter your Name'),
            ]),
          ),
          SizedBox(
            height: context.w(16),
          ),
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            controller: ref.watch(signupEmailControllerProvider),
            textAlign: TextAlign.start,
            decoration: InputDecoration(
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              hintText: 'please enter your email',
              prefixIcon: const Icon(Icons.email_outlined),
            ),
            textInputAction: TextInputAction.next,
            validator: qValidator([
              IsRequired('please enter your email'),
            ]),
          ),
          SizedBox(
            height: context.w(16),
          ),
          TextFormField(
            keyboardType: TextInputType.visiblePassword,
            controller: ref.watch(signupPasswordControllerProvider),
            obscureText: !isVisible,
            textAlign: TextAlign.start,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(context.w(12)),
              ),
              hintText: 'please enter your password',
              suffixIcon: IconButton(
                onPressed: () {
                  ref.read(signupPasswordVisibleProvider.notifier).toggle();
                },
                icon: Icon(
                  isVisible
                      ? Icons.remove_red_eye
                      : Icons.visibility_off_rounded,
                ),
              ),
              prefixIcon: const Icon(Icons.lock),
            ),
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
                child: Row(
                  children: [
                    Checkbox(
                      value: isChecked,
                      onChanged: (bool? newValue) {
                        ref.read(signupCheckProvider.notifier).state =
                            newValue!;
                      },
                    ),
                    Text(
                      'I agree with FixIt’s ',
                      style: TextStyle(
                        color: context.appTheme.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                    InkWell(
                      child: Text(
                        'term',
                        style: TextStyle(
                          color: context.appTheme.primaryBlue,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Text(' & ',
                        style: TextStyle(
                          color: context.appTheme.black,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        )),
                    InkWell(
                      child: Text(
                        'conditions',
                        style: TextStyle(
                          color: context.appTheme.primaryBlue,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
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
                    provider.signup();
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
                  child: state is SignupLoading
                      ? const CircularProgressIndicator()
                      : Text(
                          'signup',
                          style: TextStyle(
                              color: context.appTheme.white,
                              fontSize: context.w(16),
                              fontWeight: FontWeight.w700),
                        ))),
          SizedBox(
            height: context.w(24),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Already have an account?',
                style: TextStyle(
                    color: context.appTheme.black,
                    fontSize: context.w(16),
                    fontWeight: FontWeight.w500),
              ),
              InkWell(
                onTap: () {
                  context.push(AppRoutes.login);
                },
                child: Text(
                  'Login now',
                  style: TextStyle(
                      color: context.appTheme.primaryBlue,
                      fontSize: context.w(16),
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
