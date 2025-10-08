import 'package:dart_mappable/dart_mappable.dart';
part 'onboarding_model.mapper.dart';

@MappableClass()
class OnboardingModel {
  final String title;
  final String description;
  final String image;

  OnboardingModel(
      {required this.title, required this.description, required this.image});
}

List<OnboardingModel> onboardingPages = [
  OnboardingModel(
      title: 'Welcome to FixIt',
      description:
          'Discover a world of convenience and reliability. FixIt is your one stop solution for all your home service needs',
      image: 'assets/asset1.png'),
  OnboardingModel(
      image: 'assets/asset2.png',
      title: ' Find Services',
      description:
          "Browse and book a wide range of services from plumbing and electrical to appliance repair. We've got it all covered"),
  OnboardingModel(
      image: 'assets/asset3.png',
      title: '  Find Services',
      description:
          "Browse and book a wide range of services from plumbing and electrical to appliance repair. We've got it all covered")
];
