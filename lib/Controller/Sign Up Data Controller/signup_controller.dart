import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quotes_studio/View/constants/theme_view.dart';

class SignUpController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  var isLoading = false.obs; // Reactive variable for loading state

  Future<bool> addUser() async {
    var userName = nameController.text.trim();
    var userEmail = emailController.text.trim();
    var userPassword = passwordController.text.trim();

    try {
      isLoading.value = true; // Start loading
      // Create user and get UserCredential
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
          email: userEmail, password: userPassword);

      // Retrieve the user ID from the UserCredential
      String userId = userCredential.user?.uid ?? '';

      if (userId.isNotEmpty) {
        // Save user data to Firestore
        await FirebaseFirestore.instance.collection("users").doc(userId).set({
          "userName": userName,
          "userEmail": userEmail,
          "userId": userId,
          "createdAt": DateTime.now(),
        });
        Get.snackbar(
          "Congratulations",
          "Sign Up Successfully!",
          colorText: Colors.white,
          backgroundColor: secondaryColor,
          snackPosition: SnackPosition.TOP,
        );
        return true; // Sign-up successful
      } else {
        log("User ID is empty");
        return false; // Sign-up failed
      }
    } catch (e) {
      log("Error during user creation: $e");
      Get.snackbar(
        "Error",
        "Failed to Sign Up",
        colorText: Colors.white,
        backgroundColor: Colors.red,
        snackPosition: SnackPosition.TOP,
      );
      return false; // Sign-up failed
    } finally {
      isLoading.value = false; // Stop loading
    }
  }

}
