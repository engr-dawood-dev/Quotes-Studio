import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quotes_studio/View/constants/theme_view.dart';

class CustomsettingsView extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onTap;
  CustomsettingsView({super.key,required this.text,required this.icon,required this.onTap});

  @override
  Widget build(BuildContext context) {
    var appHeight= MediaQuery.of(context).size.height;
    var appWidth= MediaQuery.of(context).size.width;
    return  GestureDetector(
      onTap: onTap,
      child: Container(
        height: appHeight*0.06,
        width: appWidth*0.9,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric( horizontal: 20),
          child: Row(
            children: [
              Icon(icon,
                color: secondaryColor,),
              SizedBox(width: appWidth*0.08,),
              Text(
                text,
                style: GoogleFonts.poppins(
                    fontSize: appWidth * 0.05,
                    color: secondaryColor,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
