import 'package:flutter/material.dart';

Widget buildCard(String imagePath, String label, final VoidCallback? onTap) {
  return InkWell(
    onTap: onTap != null ? () => onTap() : null,
    child: SizedBox(
      width: 100,
      height: 100,
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(imagePath, width: 40, height: 40),
            Text(label, textAlign: TextAlign.center),
          ],
        ),
      ),
    ),
  );
}
