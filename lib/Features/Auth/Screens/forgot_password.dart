import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../Common/Widgets/Custom_button.dart';
import '../../../Common/Widgets/custom_text.dart';
import '../../../Common/Widgets/cutom_back_button1.dart';
import '../Widgets/auth_textfield.dart';
import '../Widgets/email_sent_dialog.dart';

class ForgotPassword extends StatelessWidget{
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

              //  Back Button
              const Align(
                alignment: Alignment.centerLeft,
                child: CustomBackButton1(),
              ),

              const SizedBox(height: 60),

              //  Title
              const CustomText(
                text: "Forgot Password",
                size: 20,
                weight: FontWeight.w600,
              ),

              const SizedBox(height: 8),

              //  Subtitle
              const CustomText(
                text: "please Enter email for reset Password",
                size: 13,
                color: Colors.grey,
              ),

              const SizedBox(height: 30),

              //  Email Field
              const AuthTextField(
                hint: "hello123@gmail.com",
              ),

              const SizedBox(height: 25),

              // Reset Button
              CustomButton(
                text: "Reset Password",
                onPressed: () {
                  showDialog(
                    context: context,
                    barrierDismissible: true,
                    builder: (context) => const EmailSentDialog(),
                  );
                },
              ),

              const SizedBox(height: 40),

            ],
          ),
        ),
      ),
    );

  }

}