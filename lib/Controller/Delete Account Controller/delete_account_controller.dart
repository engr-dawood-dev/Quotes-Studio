import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../View/Splash Screen/view.dart';
import '../../View/constants/theme_view.dart';

class DeleteAccount extends GetxController{
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  void deleteAccount(BuildContext context) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        String userId = user.uid;

        // 1. Delete user data from Firestore
        await _firestore.collection('users').doc(userId).delete();

        // 2. Delete user account from Firebase Authentication
        await user.delete();

        // Log the user out
        await _auth.signOut();

        // Show success message and navigate back
        Get.snackbar(
          "Congrats",
          "Account Deleted successfully",
          colorText: Colors.white,
          backgroundColor: secondaryColor,
          snackPosition: SnackPosition.TOP,
        );
        Get.off(()=>const SplashScreen());
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        Get.snackbar(
          "Error",
          "Please log in again to delete your account.",
          colorText: Colors.white,
          backgroundColor: Colors.red,
          snackPosition: SnackPosition.TOP,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "An unexpected error occurred.",
        colorText: Colors.white,
        backgroundColor: Colors.red,
        snackPosition: SnackPosition.TOP,
      );
    }
  }
}