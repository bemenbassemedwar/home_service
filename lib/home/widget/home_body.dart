import 'package:flutter/material.dart';
import 'package:home_service/core/responsive/responsive_extensions.dart';
import 'package:home_service/home/services/popular/wiidgets/service_view.dart';
import 'package:home_service/home/services/provider/provider_view.dart';
import 'package:home_service/home/widget/home_header.dart';
import 'package:home_service/home/widget/home_popular_card.dart';
import 'package:home_service/home/widget/home_text.dart';
import 'package:home_service/home/widget/search.dart';
import 'package:home_service/home/widget/service_card.dart';

class HomeBody extends StatefulWidget {
  const HomeBody({super.key});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const HomeHeader(),
          SizedBox(
            height: context.w(24),
          ),
          HomeText(
            text: 'Popular Services',
            label: 'View all',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ServiceView()),
              );
            },
          ),
          SizedBox(
            height: context.w(12),
          ),
          const HomePopularCard(),
          SizedBox(
            height: context.w(24),
          ),
          HomeText(
            text: 'Service Providers',
            label: 'View all',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProviderView()),
              );
            },
          ),
          SizedBox(
            height: context.w(12),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                const Padding(padding: EdgeInsetsGeometry.all(24)),
                const ServiceCard(
                    imagePath: 'assets/image 83(1).png',
                    name: 'Maskot Kota',
                    jobTitle: 'Plumber',
                    color: Color(0xff0054A5),
                    rating: 4.8),
                SizedBox(
                  width: context.w(15),
                ),
                const ServiceCard(
                    imagePath: 'assets/image 83(2).png',
                    name: 'Maskot Kota',
                    jobTitle: 'Plumber',
                    color: Color(0xffA400A5),
                    rating: 4.8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
