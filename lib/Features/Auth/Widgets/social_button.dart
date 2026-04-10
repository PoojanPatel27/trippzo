import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  final String image;

  const SocialButton({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65,
      width: 65,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 5,
          )
        ],
      ),
      child: Center(
        child: Image.asset(image, height: 35),
      ),
    );
  }
}