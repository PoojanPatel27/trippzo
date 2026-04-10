import 'package:flutter/material.dart';
import 'package:trippzo/common/widgets/custom_text.dart';

class EmailSentDialog extends StatelessWidget {
  const EmailSentDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // 🔹 Icon
            const Icon(
              Icons.send,
              color: Colors.orange,
              size: 28,
            ),

            const SizedBox(height: 15),

            // 🔹 Title
            const CustomText(
              text: "Check your email",
              size: 16,
              weight: FontWeight.w600,
            ),

            const SizedBox(height: 8),

            // 🔹 Subtitle
            const CustomText(
              text: "We send password recovery\ninstruction to your email",
              size: 13,
              color: Colors.grey,
              align: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}