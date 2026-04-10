import 'package:flutter/material.dart';
import 'package:trippzo/Common/Widgets/custom_text.dart';
import 'package:trippzo/Common/Widgets/cutom_back_button1.dart';
import 'package:trippzo/Core/Constants/colors.dart';
import 'package:trippzo/Features/Auth/Screens/forgot_password.dart';
import 'package:trippzo/Features/Auth/Screens/sign_up.dart';

import '../../../Common/Widgets/Custom_button.dart';
import '../Widgets/auth_textfield.dart';
import '../Widgets/social_button.dart';

class Signin extends StatelessWidget {
  const Signin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView( // ✅ FIX
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom, // ✅ keyboard fix
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const SizedBox(height: 30),

              // 🔙 Back Button
              Align(
                alignment: Alignment.centerLeft,
                child: CustomBackButton1()
              ),

              const SizedBox(height: 40),

              // 🔹 Title
              const CustomText(
                text: "Sign in now",
                size: 22,
                weight: FontWeight.w600,
              ),

              const SizedBox(height: 8),

              const CustomText(
                text: "please sign in to continue our app",
                size: 13,
                color: Colors.grey,
              ),

              const SizedBox(height: 30),

              // 🔹 Email
              const AuthTextField(hint: "hello123@gmail.com"),

              const SizedBox(height: 15),

              // 🔹 Password
              const AuthTextField(
                hint: "********",
                isPassword: true,
              ),

              const SizedBox(height: 10),

              // 🔹 Forgot Password
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotPassword(),));
                  },
                  child: CustomText(
                    text: "forgot password?",
                    size: 12,
                    color: Colors.orange,
                    weight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // 🔹 Button
              CustomButton(
                text: "Sign in",
                onPressed: () {},
              ),

              const SizedBox(height: 30),

              // 🔹 Divider
              Container(
                height: 1,
                color: Colors.grey.shade400,
              ),

              const SizedBox(height: 20),

              // 🔹 Sign Up
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) =>  SignUp()),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CustomText(
                      text: "Don't have an account? ",
                      size: 13,
                      color: Colors.grey,
                    ),
                    CustomText(
                      text: "Sign Up",
                      size: 13,
                      color: Colors.orange,
                      weight: FontWeight.w600,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Social Login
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