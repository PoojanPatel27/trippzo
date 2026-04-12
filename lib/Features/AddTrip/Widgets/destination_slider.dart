import 'package:flutter/material.dart';
import 'destination_card.dart';

class DestinationSlider extends StatefulWidget {
  final Function(String)? onChanged;

  const DestinationSlider({super.key, this.onChanged});

  @override
  State<DestinationSlider> createState() => _DestinationSliderState();
}

class _DestinationSliderState extends State<DestinationSlider> {

  final PageController _controller = PageController(viewportFraction: 0.7);
  double currentPage = 0;

  final List<Map<String, String>> destinations = [
    {"image": "assets/images/goa_img.png", "title": "Goa"},
    {"image": "assets/images/udaipur_img.png", "title": "Udaipur"},
    {"image": "assets/images/manali_img.png", "title": "Manali"},
  ];

  @override
  void initState() {
    super.initState();

    _controller.addListener(() {
      setState(() {
        currentPage = _controller.page ?? 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 350,
      child: PageView.builder(
        controller: _controller,
        itemCount: destinations.length,
        onPageChanged: (index) {
          widget.onChanged?.call(destinations[index]["title"]!);
        },
        itemBuilder: (context, index) {

          double scale = (1 - (currentPage - index).abs() * 0.2)
              .clamp(0.8, 1.0);

          return Transform.scale(
            scale: scale,
            child: DestinationCard(
              image: destinations[index]["image"]!,
              title: destinations[index]["title"]!,
            ),
          );
        },
      ),
    );
  }
}