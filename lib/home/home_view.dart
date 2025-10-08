import 'package:flutter/material.dart';
import 'package:home_service/core/responsive/responsive_extensions.dart';
import 'package:home_service/home/widget/home_body.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: EdgeInsets.all(context.w(20)),
            child: const Icon(
              Icons.phone,
              size: 24,
            ),
          )
        ],
        title: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Image.asset(
            'assets/Logo.png',
            width: context.w(40),
            height: context.w(33.4),
          ),
        ),
      ),
      body: const HomeBody(),
    );
  }
}
