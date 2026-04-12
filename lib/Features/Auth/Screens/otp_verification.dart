import 'package:flutter/material.dart';
import 'package:trippzo/Common/Widgets/cutom_back_button1.dart';
import 'package:trippzo/Features/Auth/Screens/success_screen.dart';
import 'package:trippzo/common/widgets/custom_text.dart';

class OtpVerification extends StatelessWidget {
  const OtpVerification({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            //  Back Button
            const Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: CustomBackButton1(),
              ),
            ),

            const SizedBox(height: 30),

            //  Icon
            const Icon(Icons.message_outlined, size: 60),

            const SizedBox(height: 15),

            //  Title
            const CustomText(text: "OTP", size: 22, weight: FontWeight.w600),

            const SizedBox(height: 8),

            //  Subtitle
            const CustomText(
              text:
                  "We are automatically detecting a SMS send\nto your E-mail ******@gmail.com",
              size: 13,
              color: Colors.grey,
              align: TextAlign.center,
            ),

            const SizedBox(height: 30),

            //  Bottom Blue Section
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 30,
                ),
                decoration: BoxDecoration(
                  color: Colors.lightBlueAccent.shade200,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 🔹 OTP Boxes
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        buildOtpField(context),
                        const SizedBox(width: 10),
                        buildOtpField(context),
                        const SizedBox(width: 10),
                        buildOtpField(context),
                        const SizedBox(width: 10),
                        buildOtpField(context),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // 🔹 Resend Text
                    const CustomText(
                      text: "Don’t receive an OTP ?",
                      size: 13,
                      color: Colors.white,
                    ),

                    const SizedBox(height: 5),

                    CustomText(
                      text: "Resend OTP",
                      size: 14,
                      color: Colors.white,
                      weight: FontWeight.w600,
                    ),

                    const SizedBox(height: 25),

                    // 🔹 Submit Button (white style)
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SuccessScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const CustomText(
                          text: "Submit",
                          size: 16,
                          weight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildOtpField(BuildContext context) {
  return SizedBox(
    height: 55,
    width: 45,
    child: TextField(
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      maxLength: 1,
      style: const TextStyle(
        fontFamily: "Poppins",
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      decoration: InputDecoration(
        counterText: "",
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),

      //  Auto move next
      onChanged: (value) {
        if (value.length == 1) {
          FocusScope.of(context).nextFocus();
        } else if (value.isEmpty) {
          FocusScope.of(context).previousFocus();
        }
      },
    ),
  );
}

//  OTP BOX WIDGET
class OtpBox extends StatelessWidget {
  const OtpBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      width: 45,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        "0", // placeholder
        style: TextStyle(
          fontFamily: "Poppins",
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
