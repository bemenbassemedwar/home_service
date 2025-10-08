import 'package:flutter/material.dart';
import 'package:home_service/core/theme/theme_extension.dart';
import 'package:home_service/intro/onBoarding/model/onboarding_model.dart';
import 'package:home_service/intro/onBoarding/widgets/onboarding_body.dart';
import 'package:home_service/intro/onBoarding/widgets/onboarding_button.dart';
import 'package:home_service/intro/onBoarding/widgets/onboarding_header.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
          colors: [
            context.appTheme.primaryBlue, // Start color
            const Color(0xFF00152A), // End color
          ],
        )),
        child: SafeArea(
            child: Column(
          children: [
            const OnboardingHeader(),
            Expanded(
              child: Padding(
                  padding: const EdgeInsets.only(top: 95, left: 20, right: 20),
                  child: PageView.builder(
                      itemCount: onboardingPages.length,
                      itemBuilder: (ctx, index) {
                        final item = onboardingPages[index];
                        return OnboardingBody(
                          title: item.title,
                          body: item.description,
                          image: item.image,
                        );
                      })),
            ),
            const SizedBox(
              height: 40,
            ),
            const OnboardingButton()
          ],
        )),
      ),
    );
  }
}
