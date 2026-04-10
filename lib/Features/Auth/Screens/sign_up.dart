import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:trippzo/Common/Widgets/cutom_back_button1.dart';
import 'package:trippzo/Features/Auth/Screens/otp_verification.dart';

import '../../../Common/Widgets/Custom_button.dart';
import '../../../Common/Widgets/custom_text.dart';
import '../Widgets/auth_textfield.dart';
import '../Widgets/social_button.dart';

class SignUp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const SizedBox(height: 30),

              // 🔙 Back Button
              Align(
                alignment: Alignment.centerLeft,
                child: const CustomBackButton1(),
              ),

              const SizedBox(height: 40),

              // 🔹 Title
              const CustomText(
                text: "Sign up now",
                size: 20,
                weight: FontWeight.w600,
                align: TextAlign.center,
              ),

              const SizedBox(height: 8),

              const CustomText(
                text: "please sign in to continue our app",
                size: 13,
                color: Colors.grey,
                align: TextAlign.center,
              ),

              const SizedBox(height: 30),

              // 🔹 Name
              const AuthTextField(hint: "Hello"),

              const SizedBox(height: 15),

              // 🔹 Email
              const AuthTextField(hint: "hello123@gmail.com"),

              const SizedBox(height: 15),

              // 🔹 Password
              const AuthTextField(
                hint: "********",
                isPassword: true,
              ),

              const SizedBox(height: 5),

              // 🔹 Password hint
              Align(
                alignment: Alignment.centerLeft,
                child: CustomText(
                  text: "password must be 8 character",
                  size: 11,
                  color: Colors.grey.shade500,
                ),
              ),

              const SizedBox(height: 25),

              // 🔹 Button
              CustomButton(
                text: "Sign Up",
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => OtpVerification(),));
                },
              ),

              const SizedBox(height: 30),

              // 🔹 Divider
              Container(
                height: 1,
                color: Colors.grey.shade400,
              ),

              const SizedBox(height: 20),

              // 🔹 Already have account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CustomText(
                    text: "Already an account? ",
                    size: 13,
                    color: Colors.grey,
                  ),
                  CustomText(
                    text: "Sign In",
                    size: 13,
                    color: Colors.orange,
                    weight: FontWeight.w600,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // 🔹 Social Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  SocialButton(image: "assets/images/google_logo.png"),
                  SizedBox(width: 15),
                  SocialButton(image: "assets/images/apple_logo.png"),
                  SizedBox(width: 15),
                  SocialButton(image: "assets/images/facebook_logo.png"),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}