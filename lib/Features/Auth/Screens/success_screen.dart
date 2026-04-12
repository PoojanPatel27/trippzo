import 'package:flutter/material.dart';
import 'package:trippzo/Core/Constants/colors.dart';
import 'package:trippzo/Features/AddTrip/Screens/add_trip.dart';
import 'package:trippzo/common/widgets/custom_text.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}


class _SuccessScreenState extends State<SuccessScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration(seconds: 3),(){
      Navigator.push(context, MaterialPageRoute(builder: (context) => AddTrip(),));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // 🔹 Success Icon
              Container(
                height: 120,
                width: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 60,
                ),
              ),

              const SizedBox(height: 25),

              // 🔹 Title
              const CustomText(
                text: "Register Success",
                size: 18,
                weight: FontWeight.bold,
                color: Colors.white,
              ),

              const SizedBox(height: 10),

              // 🔹 Subtitle
              const CustomText(
                text:
                "Congratulation your Password has been\ncreated. Please login to get amazing\nexperience",
                size: 13,
                color: Colors.white70,
                align: TextAlign.center,
                weight: FontWeight.bold,
              ),
            ],
          ),
        ),
      ),
    );
  }
}