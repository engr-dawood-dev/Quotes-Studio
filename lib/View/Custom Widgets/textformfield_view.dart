import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quotes_studio/View/constants/theme_view.dart';

class CustomTextFormField extends StatelessWidget {
  final String hintText;
  final TextInputType inputType;
  final bool obscureText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;

  const CustomTextFormField({super.key,
    required this.hintText,
    this.inputType = TextInputType.text,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    required this.controller,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    var appHeight = MediaQuery.of(context).size.height;
    var appWidth = MediaQuery.of(context).size.width;
    return Container(
      height: 50, // Set height for the container
      width: appWidth * 0.9, // Set width relative to screen width (90% of width)
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2), // Set container background color
        borderRadius: BorderRadius.circular(12.0), // Match border radius
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4.0,
            offset: Offset(0, 2), // Slight shadow for elevation
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: inputType,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: GoogleFonts.poppins(
            color: Colors.blueGrey,
            fontSize: 17,

          ),
          prefixIcon: prefixIcon != null ? Icon(prefixIcon,color: Colors.blueGrey,) : null,
          suffixIcon: suffixIcon != null ? Icon(suffixIcon) : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide.none, // Remove the border inside the container
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide:  BorderSide(color: secondaryColor, width: 2.0),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: const BorderSide(color: Colors.transparent, width: 1.0),
          ),
          filled: true,
          fillColor: Colors.white, // Ensure text field fill color is white
        ),
        validator: validator,
        onChanged: onChanged,
      ),
    );
  }
}
