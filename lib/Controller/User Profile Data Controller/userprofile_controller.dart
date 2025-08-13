import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quotes_studio/View/constants/theme_view.dart';

class UserProfileController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Observable to hold user data
  Rx<Map<String, dynamic>?> userData = Rx<Map<String, dynamic>?>(null);

  // Observable to manage loading state
  RxBool isLoading = false.obs;

  // Method to fetch user data
  Future<void> getUserData(String userId) async {
    isLoading.value = true; // Start loading
    try {
      if (userId.isEmpty) {
        throw ArgumentError("User ID cannot be empty");
      }

      DocumentSnapshot<Map<String, dynamic>> userDoc =
      await _firestore.collection('users').doc(userId).get();

      if (userDoc.exists) {
        userData.value = userDoc.data();
      } else {
        userData.value = null;
        print("No user data found for userId: $userId");
      }
    } catch (error) {
      print("Error fetching user data: $error");
    } finally {
      isLoading.value = false; // Stop loading
    }
  }

  // Method to update user data
  Future<void> updateUserData(String userId, String name, String email) async {
    isLoading.value = true; // Start loading
    try {
      if (userId.isEmpty) {
        throw ArgumentError("User ID cannot be empty");
      }

      Map<String, dynamic> updatedData = {
        "userName": name,
        "userEmail": email,
      };

      await _firestore.collection('users').doc(userId).update(updatedData);

      // Update the local userData observable with the new data
      userData.value = updatedData;

      Get.snackbar("Success", "User data updated successfully",
          snackPosition: SnackPosition.TOP, backgroundColor: secondaryColor, colorText: Colors.white);
    } catch (error) {
      print("Error updating user data: $error");
      Get.snackbar("Error", "Failed to update user data",
          snackPosition: SnackPosition.TOP, backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false; // Stop loading
    }
  }
}


