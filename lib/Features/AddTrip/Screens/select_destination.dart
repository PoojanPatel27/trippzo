import 'package:flutter/material.dart';
import 'package:trippzo/common/widgets/custom_button.dart';
import 'package:trippzo/common/widgets/custom_text.dart';
import '../Widgets/destination_slider.dart';
import '../Widgets/search_bar.dart';

class SelectDestination extends StatefulWidget {
  const SelectDestination({super.key});

  @override
  State<SelectDestination> createState() => _SelectDestinationState();
}

class _SelectDestinationState extends State<SelectDestination> {

  String selectedTitle = "Goa";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 20),

              // 🔹 Profile
              Row(
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundImage:
                    AssetImage("assets/images/animation1.png"),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const CustomText(
                      text: "Alex",
                      size: 13,
                      weight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // 🔹 Title
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontFamily: "Poppins",
                    fontSize: 24,
                    color: Colors.black,
                  ),
                  children: [
                    TextSpan(text: "Explore the\n"),
                    TextSpan(
                      text: "Beautiful ",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(
                      text: "world!",
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              const CustomSearchBar(),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CustomText(
                    text: "Best Destination",
                    size: 16,
                    weight: FontWeight.w600,
                  ),
                  CustomText(
                    text: "View all",
                    size: 12,
                    color: Colors.orange,
                    weight: FontWeight.bold,
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // 🔥 SLIDER WITH CALLBACK
              DestinationSlider(
                onChanged: (title) {
                  selectedTitle = title;
                },
              ),

              const Spacer(),

              // 🔥 RETURN VALUE
              CustomButton(
                text: "Select",
                onPressed: () {
                  Navigator.pop(context, selectedTitle);
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}