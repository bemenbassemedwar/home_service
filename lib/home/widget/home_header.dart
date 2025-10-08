import 'package:flutter/material.dart';
import 'package:home_service/core/responsive/responsive_extensions.dart';
import 'package:home_service/core/theme/theme_extension.dart';
import 'package:home_service/home/widget/search.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.bottomCenter,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: context.w(40)),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(context.w(16)),
            margin: EdgeInsets.symmetric(horizontal: context.w(16)),
            decoration: BoxDecoration(
              color: context.appTheme.primaryBlue,
              borderRadius: BorderRadius.circular(context.w(12)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Get 30% off',
                  style: TextStyle(
                    color: context.appTheme.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Just by Booking Home Services',
                  style: TextStyle(
                    color: context.appTheme.white,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: context.w(16)),
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.topRight,
          child: Image.asset(
            'assets/image 87.png',
            height: context.w(167),
            width: context.w(134),
            fit: BoxFit.fitHeight,
          ),
        ),
        const Search(),
      ],
    );
  }
}
