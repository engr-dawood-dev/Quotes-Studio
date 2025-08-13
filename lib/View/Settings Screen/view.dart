import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quotes_studio/View/Favourites%20Quotes%20Screen/view.dart';
import 'package:quotes_studio/View/Splash%20Screen/view.dart';
import 'package:quotes_studio/View/constants/theme_view.dart';
import '../../Controller/Delete Account Controller/delete_account_controller.dart';
import '../About US Screen/view.dart';
import '../Custom Widgets/customsettings_view.dart';
import '../Privacy Policy Screen/view.dart';
import '../Profile Edit Screen/view.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  DeleteAccount dcontroller = Get.put(DeleteAccount());
  User? userId = FirebaseAuth.instance.currentUser;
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
              SizedBox(
                width: appWidth,
                child: Row(
                  children: [
                    SizedBox(
                      width: appWidth * 0.28,
                    ),
                    Text(
                      "Settings",
                      style: GoogleFonts.poppins(
                          fontSize: appWidth * 0.06,
                          color: secondaryColor,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: appHeight * 0.09,
              ),
              CustomsettingsView(
                text: "Profile",
                icon: Icons.person,
                onTap: () {
                  Get.to(() => ProfileEditScreen(
                        userId: userId!.uid,
                      ));
                },
              ),
              SizedBox(
                height: appHeight * 0.03,
              ),
              CustomsettingsView(
                text: "Favourites",
                icon: Icons.favorite,
                onTap: () {
                  Get.to(() => FavouriteQuotes());
                },
              ),
              SizedBox(
                height: appHeight * 0.03,
              ),
              CustomsettingsView(
                text: "Privacy Policy",
                icon: Icons.article,
                onTap: () {
                  Get.to(() => const PrivacyPolicyScreen());
                },
              ),
              SizedBox(
                height: appHeight * 0.03,
              ),
              CustomsettingsView(
                text: "About Us",
                icon: Icons.info,
                onTap: () {
                  Get.to(() => const AboutUsScreen());
                },
              ),
              SizedBox(
                height: appHeight * 0.03,
              ),
              CustomsettingsView(
                text: "Log Out",
                icon: Icons.logout_outlined,
                onTap: () async {
                  await FirebaseAuth.instance.signOut();
                  Get.to(() => const SplashScreen());
                },
              ),
              SizedBox(
                height: appHeight * 0.05,
              ),
              GestureDetector(
                onTap: () {
                  dcontroller.deleteAccount(context);
                },
                child: Container(
                  height: appHeight * 0.06,
                  width: appWidth * 0.9,
                  decoration: BoxDecoration(
                      color: secondaryColor,
                      borderRadius: BorderRadius.circular(12.0)),
                  child: Center(
                    child: Text(
                      "Delete Account",
                      style: GoogleFonts.poppins(
                          fontSize: appWidth * 0.05,
                          color: Colors.white,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      )),
    );
  }
}
