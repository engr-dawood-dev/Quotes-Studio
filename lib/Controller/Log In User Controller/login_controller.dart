import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quotes_studio/View/constants/theme_view.dart';

class LoginController extends GetxController {
  final TextEditingController userEmailController = TextEditingController();
  final TextEditingController userPasswordController = TextEditingController();

  var isLoading = false.obs; // Reactive variable for loading state

  Future<bool> loginUser() async {
    var userEmail = userEmailController.text.trim();
    var userPassword = userPasswordController.text.trim();

    try {
      isLoading.value = true; // Start loading

      // Attempt to sign in the user
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: userEmail,
        password: userPassword,
      );

      // Show a success snackbar if login is successful
      Get.snackbar(
        "Success",
        "Login successfully",
        colorText: Colors.white,
        backgroundColor: secondaryColor,
        snackPosition: SnackPosition.TOP,
      );
      return true; // Login successful
    } catch (e) {
      // Show an error snackbar if login fails
      Get.snackbar(
        "Error",
       "Failed to Log In",
        colorText: Colors.white,
        backgroundColor: Colors.red,
        snackPosition: SnackPosition.TOP,
      );
      return false; // Login failed
    } finally {
      isLoading.value = false; // Stop loading
    }
  }
}
