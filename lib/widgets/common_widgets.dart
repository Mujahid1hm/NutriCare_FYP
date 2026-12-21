import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

Widget badge(String text, Color bg, Color fg) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      text,
      style: TextStyle(color: fg, fontSize: 11, fontWeight: FontWeight.bold),
    ),
  );
}

Widget bar(double value, Color color) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(5),
    child: LinearProgressIndicator(
      value: value,
      minHeight: 5,
      backgroundColor: borderGrey,
      color: color,
    ),
  );
}

Widget card({required Widget child, Color? color}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
      color: color ?? Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: borderGrey),
    ),
    child: child,
  );
}

Widget sectionTitle(String title, [String? right]) {
  return Padding(
    padding: const EdgeInsets.only(top: 12, bottom: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        if (right != null)
          Text(right, style: const TextStyle(fontSize: 11, color: navy)),
      ],
    ),
  );
}
