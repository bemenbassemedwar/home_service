import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:home_service/home/services/provider/widgets/provider_body.dart';
import 'package:home_service/home/services/provider/widgets/provider_builder.dart';

class ProviderView extends StatelessWidget {
  const ProviderView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            context.pop();
          },
          child: const Icon(
            Icons.arrow_back,
            color: Color(0xff0054A5),
          ),
        ),
        title: const Text(
          'Services Providers',
          style:
              TextStyle(color: Color(0xff2B54A4), fontWeight: FontWeight.w700),
        ),
      ),
      body: const ProviderBody(),
    );
  }
}
