import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/theme_view.dart';

class Customcontainer extends StatelessWidget {
  String text;
  String? texttwo;
  final VoidCallback onTap;
  Customcontainer({super.key, required this.text, this.texttwo, required this.onTap});

  @override
  Widget build(BuildContext context) {
    var appHeight = MediaQuery.of(context).size.height;
    var appWidth = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: appHeight * 0.1,
        width: appWidth * 0.25,
        decoration: BoxDecoration(
          color: const Color(0xFFB2F2F7),
            border: Border.all(color: secondaryColor),
            boxShadow: const [
              BoxShadow(
                color: Colors.white, // Shadow color
                spreadRadius: 0.5, // How much the shadow spreads
                blurRadius: 1, // Softness of the shadow
                offset: Offset(1, 1), // Position of the shadow (x, y)
              ),
            ],
            // gradient: const LinearGradient(
            //   begin: Alignment.topCenter,
            //   end: Alignment.bottomRight,
            //   colors: [
            //     Color(0xFFFFFFFF),
            //     Color(0xFFFEB47B),
            //   ],
            // ),
            borderRadius: BorderRadius.circular(12.0)),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.robotoSlab(
                fontSize: appWidth * 0.05,
                // color: secondaryColor,
                color: const Color(0xFF4A4A4A),
                fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
