import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trippzo/Common/Widgets/Custom_button.dart';
import 'package:trippzo/Features/Onboarding/Screens/Animation2.dart';

class Animation1 extends StatelessWidget {
  final PageController controller;
  const Animation1({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [

          // 🔷 Top Image Section
          Expanded(
            flex: 6,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              child: Image.asset(
                "assets/images/animation1.png", // your image
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),


          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  // Title
                  RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      children: [
                        TextSpan(text: "Life is short and the\nworld is ",style: TextStyle(fontFamily: "Poppins")),
                        TextSpan(
                          text: "wide",
                          style: TextStyle(color: Colors.orange),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Description
                  const Text(
                    "At Friends tours and travel, we customize\nreliable and trustworthy educational tours to\ndestinations all over the world",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 20),




                  const SizedBox(height: 25),

                  // Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child:
                    CustomButton(text: "Get Staretd", onPressed: (){

                    }),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}