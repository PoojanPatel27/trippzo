import 'package:flutter/material.dart';
import 'package:trippzo/common/widgets/custom_text.dart';

class TripInputTile extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const TripInputTile({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Center(
          child: CustomText(
            text: text,
            size: 14,
            weight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}