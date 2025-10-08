import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:home_service/core/theme/theme_extension.dart';
import 'package:home_service/home/services/popular/wiidgets/service_body.dart';

class ServiceView extends StatefulWidget {
  const ServiceView({super.key});

  @override
  State<ServiceView> createState() => _ServiceViewState();
}

class _ServiceViewState extends State<ServiceView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            context.pop();
          },
          child: Icon(
            Icons.arrow_back,
            color: context.appTheme.primaryBlue,
          ),
        ),
        title: Text(
          'Popular services',
          style: TextStyle(
              color: context.appTheme.primaryBlue, fontWeight: FontWeight.w700),
        ),
      ),
      body: const ServiceBody(),
    );
  }
}
