import 'package:flutter/material.dart';
import 'package:trippzo/Common/Widgets/Custom_button.dart';
import 'package:trippzo/Core/Constants/colors.dart';
import 'package:trippzo/Features/Auth/Screens/SignIn.dart';


class Animation3 extends StatelessWidget {
  final PageController controller;

  const Animation3({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [

          // 🔷 Top Image
          Expanded(
            flex: 6,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              child: Image.asset(
                "assets/images/animation3.jpg", // your image
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔷 Bottom Content
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  // 🔹 Title
                  RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      style: TextStyle(
                        fontFamily: "Poppins",
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      children: [
                        TextSpan(text: "People don’t take trips,\ntrips take "),
                        TextSpan(
                          text: "people",
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // 🔹 Description
                  const Text(
                    "To get the best of your adventure you just\nneed to leave and go where you like. we are\nwaiting for you.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const SizedBox(height: 25),

                  // 🔹 Button (FINAL SCREEN)
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child:
                    CustomButton(text: "Get Staretd",color: AppColors.buttonPrimary, onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Signin(),));
                    },
                    )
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