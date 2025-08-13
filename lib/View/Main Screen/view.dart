import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quotes_studio/View/Quotes%20Catagories/Life%20Category%20Screen/view.dart';
import 'package:quotes_studio/View/Quotes%20Catagories/Love%20Category%20Screen/view.dart';
import '../Custom Widgets/customcontainer_view.dart';
import '../Quotes Catagories/Believe Category Screen/view.dart';
import '../Quotes Catagories/Family Category Screen/view.dart';
import '../Quotes Catagories/Friend Ship Category Screen/view.dart';
import '../Quotes Catagories/Health Category Screen/view.dart';
import '../Quotes Catagories/Leader Ship Category Screen/view.dart';
import '../Quotes Catagories/Motivation Category Screen/view.dart';
import '../Quotes Catagories/Self Love Category Screen/view.dart';
import '../Quotes Catagories/Stress Anxiety Category Screen/view.dart';
import '../Quotes Catagories/Strong Mindset Category Screen/view.dart';
import '../Quotes Catagories/Success Catagory Screen/view.dart';
import '../Quotes Catagories/Travel Category Screen/view.dart';
import '../Quotes Catagories/Wealth Category Screen/view.dart';
import '../Quotes Catagories/Wisdom Category Screen/view.dart';
import '../constants/theme_view.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    var appHeight = MediaQuery.of(context).size.height;
    var appWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
          child: Container(
        height: appHeight,
        width: appWidth,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFEB47B),
              Color(0xFF12FFF7),
              // Light Aqua Blue
              // Soft Purple-Blue
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.bottomCenter,
                child: Text(
                  "Quotes Studio",
                  style: GoogleFonts.poppins(
                      fontSize: appWidth * 0.08,
                      color: secondaryColor,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Text(
                  "Where Words Inspire Wisdom",
                  style: GoogleFonts.poppins(
                      fontSize: appWidth * 0.04,
                      color: const Color(0xFF4A4A4A),
                      fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: appHeight * 0.04,
              ),
              SizedBox(
                height: appHeight * 0.14,
                width: appWidth * 0.9,
                // color: Colors.amber,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Customcontainer(
                      text: "Success",
                      onTap: () {
                        Get.to(() => SuccessCategoryScreen());
                      },
                    ),
                    Customcontainer(
                      text: "Strong\nMindset",
                      onTap: () {
                        Get.to(() => StrongMindsetScreen());
                      },
                    ),
                    Customcontainer(
                      text: "Love",
                      onTap: () {
                        Get.to(() => LoveCategoryScreen());
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: appHeight * 0.14,
                width: appWidth * 0.9,
                // color: Colors.amber,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Customcontainer(
                      text: "Life",
                      onTap: () {
                        Get.to(() => LifeCategoryScreen());
                      },
                    ),
                    Customcontainer(
                      text: "Wisdom",
                      onTap: () {
                        Get.to(() => WisdomCategoryScreen());
                      },
                    ),
                    Customcontainer(
                      text: "Friend\nShip",
                      onTap: () {
                        Get.to(() => FriendShipCategoryScreen());
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: appHeight * 0.14,
                width: appWidth * 0.9,
                // color: Colors.amber,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Customcontainer(
                      text: "Leader\nShip",
                      onTap: () {
                        Get.to(() => LeaderShipCategoryScreen());
                      },
                    ),
                    Customcontainer(
                      text: "Self\nLove",
                      onTap: () {
                        Get.to(() => SelfLoveCategoryScreen());
                      },
                    ),
                    Customcontainer(
                      text: "Family",
                      onTap: () {
                        Get.to(() => FamilyCategoryScreen());
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: appHeight * 0.14,
                width: appWidth * 0.9,
                // color: Colors.amber,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Customcontainer(
                      text: "Stress &\nAnxiety",
                      onTap: () {
                        Get.to(() => StressAnxietyCategoryScreen());
                      },
                    ),
                    Customcontainer(
                      text: "Motiva\ntion",
                      onTap: () {
                        Get.to(() => MotivationCategoryScreen());
                      },
                    ),
                    Customcontainer(
                      text: "Believe",
                      onTap: () {
                        Get.to(() => BelieveCategoryScreen());
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: appHeight * 0.14,
                width: appWidth * 0.9,
                // color: Colors.amber,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Customcontainer(
                      text: "Health",
                      onTap: () {
                        Get.to(() => HealthCategoryScreen());
                      },
                    ),
                    Customcontainer(
                      text: "Wealth",
                      onTap: () {
                        Get.to(() => WealthCategoryScreen());
                      },
                    ),
                    Customcontainer(
                      text: "Travel",
                      onTap: () {
                        Get.to(() => TravelCategoryScreen());
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      )),
    );
  }
}
