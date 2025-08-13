import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:quotes_studio/View/constants/theme_view.dart';

class ForgotController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  var isLoading = false.obs;

  Future<bool> forgotPassword() async {
    var forgotEmail = emailController.text.trim();

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: forgotEmail);
      Get.snackbar(
        "Success",
        "Reset Email Sent Successfully!",
        snackPosition: SnackPosition.TOP,
        backgroundColor: secondaryColor,
        colorText: CupertinoColors.white,
      );
      return true;
    } catch (error) {
      Get.snackbar(
        "Error",
        "Something went wrong. Please try again.",
        snackPosition: SnackPosition.TOP,
        backgroundColor: CupertinoColors.systemRed,
        colorText: CupertinoColors.white,
      );
      return false;
    } finally{
      isLoading.value=false;
    }
  }
}
