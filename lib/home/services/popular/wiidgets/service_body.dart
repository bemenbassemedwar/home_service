import 'package:flutter/material.dart';
import 'package:home_service/home/build_card.dart';
import 'package:home_service/home/services/popular/wiidgets/card_builder.dart';

class ServiceBody extends StatelessWidget {
  const ServiceBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildMaintenance(),
          _buildCleaning(),
          _buildHomeImprovement(),
          _buildSecurity(),
          _buildCarMaintenance(),
          _buildHandyman(),
          _buildPainting(),
          _buildOtherServices(),
        ],
      ),
    );
  }

  CardBuilder _buildMaintenance() {
    return CardBuilder(title: 'Maintenance', items: [
      ServiceItem(() {},
          imagePath: 'assets/Air Conditenior.png', label: 'Air Condition'),
      ServiceItem(() {}, imagePath: 'assets/Multimeter.png', label: 'Electric'),
      ServiceItem(() {},
          imagePath: 'assets/image 100.png', label: 'Siding repair'),
      ServiceItem(() {},
          imagePath: 'assets/Air Conditenior.png', label: 'Air Condition'),
    ]);
  }

  CardBuilder _buildCleaning() {
    return CardBuilder(title: 'Cleaning', items: [
      ServiceItem(() {},
          imagePath: 'assets/Spin Mop.png', label: 'Home Flooring'),
      ServiceItem(() {}, imagePath: 'assets/image 101.png', label: 'Gutter'),
      ServiceItem(() {}, imagePath: 'assets/Laundry.png', label: 'Carpet'),
      ServiceItem(() {},
          imagePath: 'assets/image 100.png', label: 'Siding repair'),
    ]);
  }

  CardBuilder _buildHomeImprovement() {
    return CardBuilder(title: 'Home improvement', items: [
      ServiceItem(() {}, imagePath: 'assets/image 109.png', label: 'Drilling'),
      ServiceItem(() {}, imagePath: 'assets/image 102.png', label: 'Lawn'),
      ServiceItem(() {},
          imagePath: 'assets/image 103.png', label: 'Weed control'),
      ServiceItem(() {},
          imagePath: 'assets/image 100.png', label: 'Siding repair'),
    ]);
  }

  CardBuilder _buildSecurity() {
    return CardBuilder(title: 'Security', items: [
      ServiceItem(() {}, imagePath: 'assets/CCTV.png', label: 'Cameras'),
      ServiceItem(() {},
          imagePath: 'assets/image 104.png', label: 'Burglar alarm'),
      ServiceItem(() {},
          imagePath: 'assets/image 105.png', label: 'Sturdy lock'),
      ServiceItem(() {},
          imagePath: 'assets/image 100.png', label: 'Siding repair'),
    ]);
  }

  CardBuilder _buildCarMaintenance() {
    return CardBuilder(title: 'Car Maintenance', items: [
      ServiceItem(() {},
          imagePath: 'assets/Car Waxing.png', label: 'Car washer'),
      ServiceItem(() {},
          imagePath: 'assets/image 109(1).png', label: 'Oil change'),
      ServiceItem(() {},
          imagePath: 'assets/image 110.png', label: 'Car battery'),
      ServiceItem(() {},
          imagePath: 'assets/image 100.png', label: 'Siding repair'),
    ]);
  }

  CardBuilder _buildHandyman() {
    return CardBuilder(title: 'Handyman Services', items: [
      ServiceItem(() {}, imagePath: 'assets/image 108.png', label: 'Furniture'),
      ServiceItem(() {}, imagePath: 'assets/image 111.png', label: 'Door'),
      ServiceItem(() {}, imagePath: 'assets/image 112.png', label: 'Shelving'),
      ServiceItem(() {},
          imagePath: 'assets/image 100.png', label: 'Siding repair'),
    ]);
  }

  CardBuilder _buildPainting() {
    return CardBuilder(title: 'Painting Services', items: [
      ServiceItem(() {}, imagePath: 'assets/image 113.png', label: 'Interior'),
      ServiceItem(() {}, imagePath: 'assets/image 114.png', label: 'Exterior'),
      ServiceItem(() {}, imagePath: 'assets/image 115.png', label: 'Wall'),
      ServiceItem(() {},
          imagePath: 'assets/image 100.png', label: 'Siding repair'),
    ]);
  }

  CardBuilder _buildOtherServices() {
    return CardBuilder(title: 'Other services', items: [
      ServiceItem(() {}, imagePath: 'assets/image 116.png', label: 'Dish wash'),
      ServiceItem(() {}, imagePath: 'assets/image 117.png', label: 'Loading'),
      ServiceItem(() {}, imagePath: 'assets/image 118.png', label: 'Cutting'),
      ServiceItem(() {},
          imagePath: 'assets/image 100.png', label: 'Siding repair'),
    ]);
  }
}
