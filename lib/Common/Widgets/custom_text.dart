import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double size;
  final FontWeight weight;
  final Color color;
  final TextAlign align;
  final int? maxLines;

  const CustomText({
    super.key,
    required this.text,
    this.size = 14,
    this.weight = FontWeight.w400,
    this.color = const Color(0xFF1C1C1C),
    this.align = TextAlign.start,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
      style: TextStyle(
        fontFamily: "Poppins",
        fontSize: size,
        fontWeight: weight,
        color: color,
      ),
    );
  }
}