import 'dart:async'; // For Timer
import 'package:flutter/material.dart';
import 'package:quotes_studio/View/Login%20Screen/view.dart';
import 'package:quotes_studio/View/OnBoarding%20Screen/view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Start a timer of 3 seconds
    Timer(const Duration(seconds: 3), () {
      // Navigate to the next screen after the timer ends
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnBoardingScreen()), // Replace with your next screen widget
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    var appHeight = MediaQuery.of(context).size.height;
    var appWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.black, // Set background color to black
      body: Center(
        child: Container(
          height: appHeight*0.25,
          width: appWidth*0.45,
          decoration: const BoxDecoration(
            image: DecorationImage(image: AssetImage("assets/images/splash.png")),
          ),
        )
      ),
    );
  }
}