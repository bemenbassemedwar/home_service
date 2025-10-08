import 'package:flutter/material.dart';
import 'package:home_service/core/theme/theme_extension.dart';
import 'package:home_service/home/services/provider/widgets/provider_builder.dart';
import 'package:home_service/home/widget/service_card.dart';

class ProviderBody extends StatelessWidget {
  const ProviderBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ProviderBuilder(
            header: 'Electrician Providers',
            image: 'assets/Multimeter.png',
            onTap: () {},
            providers: [
              ServiceProvider(
                name: 'Maskot Kota',
                jobTitle: 'Plumber',
                color: context.appTheme.primaryBlue,
                rating: 4.8,
                imagePath: 'assets/image 83(1).png',
              ),
              ServiceProvider(
                name: 'Maskot Kota',
                jobTitle: 'Plumber',
                color: context.appTheme.primaryBlue,
                rating: 4.8,
                imagePath: 'assets/image 83(1).png',
              ),
              ServiceProvider(
                name: 'Maskot Kota',
                jobTitle: 'Plumber',
                color: context.appTheme.primaryBlue,
                rating: 4.8,
                imagePath: 'assets/image 83(1).png',
              ),
            ],
          ),
          ProviderBuilder(
            image: 'assets/Multimeter.png',
            header: 'Electrician Providers',
            onTap: () {},
            providers: [
              ServiceProvider(
                name: 'Maskot Kota',
                jobTitle: 'Plumber',
                color: context.appTheme.primaryBlue,
                rating: 4.8,
                imagePath: 'assets/image 83(1).png',
              ),
              ServiceProvider(
                name: 'Maskot Kota',
                jobTitle: 'Plumber',
                color: context.appTheme.primaryBlue,
                rating: 4.8,
                imagePath: 'assets/image 83(1).png',
              ),
              ServiceProvider(
                name: 'Maskot Kota',
                jobTitle: 'Plumber',
                color: context.appTheme.primaryBlue,
                rating: 4.8,
                imagePath: 'assets/image 83(1).png',
              ),
            ],
          ),
          ProviderBuilder(
            header: 'Electrician Providers',
            image: 'assets/Multimeter.png',
            onTap: () {},
            providers: [
              ServiceProvider(
                name: 'Maskot Kota',
                jobTitle: 'Plumber',
                color: context.appTheme.primaryBlue,
                rating: 4.8,
                imagePath: 'assets/image 83(1).png',
              ),
              ServiceProvider(
                name: 'Maskot Kota',
                jobTitle: 'Plumber',
                color: context.appTheme.primaryBlue,
                rating: 4.8,
                imagePath: 'assets/image 83(1).png',
              ),
              ServiceProvider(
                name: 'Maskot Kota',
                jobTitle: 'Plumber',
                color: context.appTheme.primaryBlue,
                rating: 4.8,
                imagePath: 'assets/image 83(1).png',
              ),
            ],
          )
        ],
      ),
    );
  }
}
