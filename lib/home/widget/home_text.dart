import 'package:flutter/material.dart';
import 'package:home_service/core/theme/theme_extension.dart';

class HomeText extends StatelessWidget {
  final String? text;
  final String? label;
  final VoidCallback? onTap;
  final String? image;
  final EdgeInsetsGeometry? padding;

  const HomeText({
    super.key,
    this.text,
    this.label,
    this.onTap,
    this.image,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              if (image != null)
                Image.asset(
                  image!,
                  width: 23,
                  height: 24,
                ),
              Text(
                text ?? '',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: onTap,
                child: Text(
                  label ?? '',
                  style: TextStyle(
                    color: context.appTheme.primaryBlue,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
