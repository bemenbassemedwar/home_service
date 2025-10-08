import 'package:flutter/material.dart';
import 'package:home_service/core/responsive/responsive_extensions.dart';
import 'package:home_service/core/theme/theme_extension.dart';

class ServiceCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final String jobTitle;
  final Color color;
  final double rating;

  const ServiceCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.jobTitle,
    required this.color,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.w(156),
      height: context.w(222),
      decoration: BoxDecoration(
        color: const Color.fromARGB(246, 240, 233, 233),
        borderRadius: BorderRadius.circular(context.w(1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(context.w(12)),
            child: Container(
              color: color,
              padding: EdgeInsets.all(context.w(8)),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                height: context.w(110),
                width: context.w(72),
              ),
            ),
          ),
          Text(
            name,
            style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: context.appTheme.black),
          ),
          Text(
            jobTitle,
            style: TextStyle(color: context.appTheme.black, fontSize: 12),
          ),
          Row(
            children: [
              Flexible(
                child: Image.asset(
                  'assets/Star 12.png',
                  width: context.w(12),
                  height: context.w(12),
                ),
              ),
              SizedBox(
                width: context.w(2),
              ),
              Text(rating.toString()),
              SizedBox(
                width: context.w(19),
              ),
              ElevatedButton(
                  onPressed: () {},
                  style: ButtonStyle(
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(context.w(8)),
                      ),
                    ),
                    backgroundColor:
                        WidgetStatePropertyAll(context.appTheme.primaryBlue),
                  ),
                  child: Text(
                    'Details',
                    style: TextStyle(
                      color: context.appTheme.white,
                    ),
                  ))
            ],
          )
        ],
      ),
    );
  }
}
