import 'package:flutter/material.dart';
import 'package:home_service/core/responsive/responsive_extensions.dart';
import 'package:home_service/home/build_card.dart';

class HomePopularCard extends StatelessWidget {
  const HomePopularCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(
            width: context.w(20),
          ),
          buildCard('assets/Plumber.png', 'Plumbing', () {}),
          SizedBox(
            width: context.w(12),
          ),
          buildCard('assets/Multimeter.png', 'Electric work', () {}),
          SizedBox(
            width: context.w(12),
          ),
          buildCard('assets/Group 1000003289.png', 'Solar', () {}),
          SizedBox(
            width: context.w(12),
          ),
          buildCard('assets/Air Conditenior.png', 'Air Condition', () {})
        ],
      ),
    );
  }
}
