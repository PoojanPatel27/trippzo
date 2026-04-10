import 'package:flutter/material.dart';
import 'package:trippzo/Features/SplashScreen/SplashScreen.dart';
import 'package:trippzo/Theme/app_theme.dart';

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
      theme:
      // ThemeData(
      //
      //   colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      // ),
      AppTheme.lightTheme,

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


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

      ),
      body: Container(),

    );
  }
}
