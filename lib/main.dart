import 'package:flutter/material.dart';
import 'package:trippzo/Features/SplashScreen/SplashScreen.dart';
import 'package:trippzo/Features/TripDashboard/Screens/balance.dart';
import 'package:trippzo/Features/TripDashboard/Screens/chat.dart';
import 'package:trippzo/Features/TripDashboard/Screens/expense.dart';
import 'package:trippzo/Features/TripDashboard/Screens/profile.dart';
import 'package:trippzo/Features/TripDashboard/Screens/report_screen.dart';
import 'package:trippzo/Theme/app_theme.dart';

// 👉 Import your screens


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trippzo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      // Start with Splash
      home: Splashscreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int currentIndex = 0;

  // Screens for each tab
  final List<Widget> screens = [
    Expense(),// Expenses
    Balance(),
    ReportScreen(),
    Chat(),
    Profile(), 
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      //  Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Expenses",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: "Balance",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart),
            label: "Reports",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: "Chat",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}