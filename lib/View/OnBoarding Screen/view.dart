import 'package:flutter/material.dart';
import 'package:fancy_onboarding_screen/fancy_onboarding_screen.dart';
import 'package:fancy_onboarding_screen/core/model/onboarding_item_model.dart';
import 'package:get/get.dart';
import 'package:quotes_studio/View/Login%20Screen/view.dart';
import 'package:quotes_studio/View/constants/theme_view.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<OnBoardingItemModel> boardingItemsList = [
      OnBoardingItemModel(
        title: 'Welcome to Quotes Studio',
        titleColor: secondaryColor,
        subtitle: 'Discover a world of inspiration with carefully curated quotes across all your favorite categories.',
        image: 'assets/images/welcome.png',
      ),
       OnBoardingItemModel(
        title: 'Quotes for Every Mood',
        titleColor: secondaryColor,
        subtitle:
            'Dive into wisdom, motivation, and joy—crafted to uplift and empower your everyday moments.',
        image: 'assets/images/quotes.png',
      ),
       OnBoardingItemModel(
        title: 'Get Started',
        titleColor: secondaryColor,
        subtitle: 'Save, share, and explore quotes that resonate with you, all in one beautifully designed app.',
        image: 'assets/images/starts.png',
      ),
    ];
    return Scaffold(
      body: FancyOnBoardingScreen(
        backgroundGradient:  const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFEB47B),
          Color(0xFF12FFF7),
           // Light Aqua Blue
           // Soft Purple-Blue
        ],
      ),
        activeIndicatorColor: secondaryColor,
        boardingScreenColor: secondaryColor,
        onBoardingItems: boardingItemsList,
        onBtnTap: () {
          Get.to(()=>const LoginScreen());
        },
      ),
    );
  }
}
