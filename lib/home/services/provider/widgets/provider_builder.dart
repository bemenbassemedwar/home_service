import 'package:flutter/material.dart';
import 'package:home_service/home/widget/home_text.dart';
import 'package:home_service/home/widget/service_card.dart';

class ProviderBuilder extends StatelessWidget {
  final String header;
  final VoidCallback? onTap;
  final List<ServiceProvider> providers;
  final String image;

  const ProviderBuilder({
    super.key,
    required this.header,
    required this.onTap,
    required this.providers,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HomeText(
          padding: const EdgeInsets.only(left: 15, right: 24),
          image: image,
          text: header,
          label: 'View all',
          onTap: onTap,
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Row(
              children: providers
                  .map((provider) => Padding(
                        padding: const EdgeInsets.only(right: 15),
                        child: ServiceCard(
                          imagePath: provider.imagePath,
                          name: provider.name,
                          jobTitle: provider.jobTitle,
                          color: provider.color,
                          rating: provider.rating,
                        ),
                      ))
                  .toList(),
            ),
          ),
        )
      ],
    );
  }
}

class ServiceProvider {
  final String imagePath;
  final String name;
  final String jobTitle;
  final Color color;
  final double rating;

  const ServiceProvider({
    required this.imagePath,
    required this.name,
    required this.jobTitle,
    required this.color,
    required this.rating,
  });
}
