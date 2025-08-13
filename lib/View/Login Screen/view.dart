import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quotes_studio/View/Custom%20Widgets/textformfield_view.dart';
import 'package:quotes_studio/View/Forgot%20Password%20Screen/view.dart';
import 'package:quotes_studio/View/constants/theme_view.dart';

import '../../Controller/Log In User Controller/login_controller.dart';
import '../Home Screen/view.dart';
import '../Privacy Policy Screen/view.dart';
import '../Sign Up Screen/view.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LoginController loginController = Get.put(LoginController());
  bool? isChecked = false;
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
                    "Welcome,",
                    style: GoogleFonts.poppins(
                        fontSize: appWidth * 0.08,
                        color: secondaryColor,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "Sign in to continue!",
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
                  controller: loginController.userEmailController,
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
                CustomTextFormField(
                  hintText: "Enter your password",
                  prefixIcon: Icons.remove_red_eye_rounded,
                  inputType: TextInputType.emailAddress,
                  controller: loginController.userPasswordController,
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
                  onTap: () async {
                    if (isChecked == false) {
                      // Show snackbar if checkbox is not marked
                      Get.snackbar(
                        "Notice",
                        "Please mark the checkbox and read the Privacy Policy",
                        colorText: Colors.white,
                        backgroundColor: Colors.red,
                        snackPosition: SnackPosition.TOP,
                      );
                    } else {
                      // Attempt to log in
                      bool loginSuccess = await loginController.loginUser();
                      if (loginSuccess) {
                        // Navigate to HomeScreen only if login is successful
                        Get.to(() => const HomeScreen());
                      }
                    }
                  },
                  child: Obx(() => Container(
                    height: appHeight * 0.06,
                    width: appWidth * 0.9,
                    decoration: BoxDecoration(
                      color: secondaryColor,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Center(
                      child: loginController.isLoading.value
                          ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                          : Text(
                        "Login",
                        style: GoogleFonts.poppins(
                          fontSize: appWidth * 0.05,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  )),
                ),


                SizedBox(
                  height: appHeight * 0.02,
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    onTap: () {
                      Get.to(()=>const ForgotScreen());
                    },
                    child: Text(
                      "Forgot Password?",
                      style: GoogleFonts.poppins(
                        fontSize: appWidth * 0.05,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: appHeight * 0.05,
                ),
                SizedBox(
                  height: appHeight * 0.08,
                  width: appWidth * 0.9,
                  child: Row(
                    children: [
                      Checkbox(
                          value: isChecked,
                          activeColor: secondaryColor,
                          onChanged: (newBool) {
                            setState(() {
                              isChecked = newBool;
                            });
                          }),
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
                              const TextSpan(
                                  text: "By continuing, please accept the  "),
                              TextSpan(
                                  text: "Privacy Policy",
                                  style: GoogleFonts.poppins(
                                      color: secondaryColor,
                                      decoration: TextDecoration.underline),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // Navigate to PrivacyPolicyScreen
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                        const PrivacyPolicyScreen(),
                                      ),
                                    );
                                  },
                              ),
                              const TextSpan(text: "  of app!"),
                            ])),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  // flex: 1,
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: RichText(
                        text: TextSpan(
                            style: GoogleFonts.poppins(
                              fontSize: appWidth * 0.04,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                            children: <TextSpan>[
                              const TextSpan(
                                  text: "Don't have an account?  "),
                              TextSpan(
                                  text: "Sign Up",
                                  style: GoogleFonts.poppins(
                                      color: secondaryColor,
                                      decoration: TextDecoration.underline),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Get.to(()=>const SignUpScreen());
                                  },

                              ),
                            ])),
                  ),
                )


              ],
            ),
          ),
        ),
      ),
    );
  }
}
