import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../Controller/Forgot Password Controller/forgot_controller.dart';
import '../Custom Widgets/textformfield_view.dart';
import '../Login Screen/view.dart';
import '../constants/theme_view.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends State<ForgotScreen> {
  final ForgotController fcontroller = Get.put(ForgotController());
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
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Forgot Password?",
                  style: GoogleFonts.poppins(
                      fontSize: appWidth * 0.08,
                      color: secondaryColor,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "No worries, We'll send you reset instructions",
                  style: GoogleFonts.poppins(
                    fontSize: appWidth * 0.06,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(
                height: appHeight * 0.1,
              ),
              CustomTextFormField(
                hintText: "Enter your email",
                prefixIcon: Icons.email_outlined,
                inputType: TextInputType.emailAddress,
                controller: fcontroller.emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an email';
                  }
                  return null;
                },
              ),
              SizedBox(
                height: appHeight * 0.03,
              ),
              GestureDetector(
                  onTap: () async{
                   await fcontroller.forgotPassword();
                   Get.off(()=>const LoginScreen());
                  },
                  child: Obx(
                    () => Container(
                      height: appHeight * 0.06,
                      width: appWidth * 0.9,
                      decoration: BoxDecoration(
                          color: secondaryColor,
                          borderRadius: BorderRadius.circular(12.0)),
                      child: Center(
                        child: fcontroller.isLoading.value
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : Text(
                                "Reset Email",
                                style: GoogleFonts.poppins(
                                    fontSize: appWidth * 0.05,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500),
                              ),
                      ),
                    ),
                  )),
              SizedBox(
                height: appHeight * 0.03,
              ),
              Flexible(
                // flex: 1,
                child: RichText(
                    text: TextSpan(
                        style: GoogleFonts.poppins(
                          fontSize: appWidth * 0.04,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                        children: <TextSpan>[
                      const TextSpan(text: "Back to   "),
                      TextSpan(
                        text: "Login",
                        style: GoogleFonts.poppins(
                            color: secondaryColor,
                            decoration: TextDecoration.underline),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Get.to(() => const LoginScreen());
                          },
                      ),
                    ])),
              )
            ],
          ),
        ),
      )),
    );
  }
}
