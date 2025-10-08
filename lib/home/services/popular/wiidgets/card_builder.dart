import 'package:flutter/material.dart';
import 'package:home_service/core/responsive/responsive_extensions.dart';
import 'package:home_service/home/build_card.dart';

class CardBuilder extends StatelessWidget {
  final String title;

  final List<ServiceItem> items;
  const CardBuilder({super.key, required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(context.w(24)),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: context.w(12),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                    children: items
                        .map((item) => Row(
                              children: [
                                buildCard(
                                    item.imagePath, item.label, item.onTap),
                                SizedBox(width: context.w(12)),
                              ],
                            ))
                        .toList()),
              )
            ],
          ),
        ],
      ),
    );
  }
}

class ServiceItem {
  final String imagePath;
  final String label;
  final VoidCallback onTap;

  ServiceItem(this.onTap, {required this.imagePath, required this.label});
}
