import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../Controller/User Profile Data Controller/userprofile_controller.dart';
import '../Custom Widgets/textformfield_view.dart';
import '../constants/theme_view.dart';

class ProfileEditScreen extends StatefulWidget {
  final String userId;

  const ProfileEditScreen({super.key, required this.userId});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  final UserProfileController pcontroller = Get.put(UserProfileController());
  final TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Fetch user data when the screen is initialized
    pcontroller.getUserData(widget.userId).then((_) {
      // Populate the name controller if data is fetched successfully
      final userData = pcontroller.userData.value;
      if (userData != null) {
        nameController.text = userData['userName'] ?? '';
      }
    });
  }

  @override
  void dispose() {
    // Dispose of the TextEditingController to avoid memory leaks
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var appHeight = MediaQuery.of(context).size.height;
    var appWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Obx(() {
        if (pcontroller.isLoading.value) {
          // Show a loading indicator while fetching or updating data
          return Center(
            child: CircularProgressIndicator(
              color: secondaryColor,
            ),
          );
        }

        if (pcontroller.userData.value == null) {
          // Show a message if no user data is found
          return Center(
            child: Text(
              "User data not found.",
              style: TextStyle(color: secondaryColor, fontSize: 16),
            ),
          );
        }

        final email = pcontroller.userData.value?['userEmail'] ?? '';

        return SafeArea(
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
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              child: Column(
                children: [
                  SizedBox(
                    width: appWidth,
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: Icon(
                            Icons.arrow_back_ios,
                            color: secondaryColor,
                          ),
                        ),
                        SizedBox(width: appWidth * 0.12),
                        Text(
                          "Personal Information",
                          style: GoogleFonts.poppins(
                              fontSize: appWidth * 0.05,
                              color: secondaryColor,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: appHeight * 0.05),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Name",
                      style: GoogleFonts.poppins(
                        fontSize: appWidth * 0.06,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: appHeight * 0.02),
                  CustomTextFormField(
                    hintText: "Your Name",
                    prefixIcon: Icons.person_outline,
                    inputType: TextInputType.name,
                    controller: nameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a name';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: appHeight * 0.03),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Email",
                      style: GoogleFonts.poppins(
                        fontSize: appWidth * 0.06,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: appHeight * 0.02),
                  Container(
                    height: 50,
                    width: appWidth * 0.9,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12.0),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4.0,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextFormField(
                      readOnly: true,
                      initialValue: email,
                      decoration: InputDecoration(
                        hintText: "Your Email",
                        prefixIcon: const Icon(
                          Icons.email_outlined,
                          color: Colors.blueGrey,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide:
                          BorderSide(color: secondaryColor, width: 2.0),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: const BorderSide(
                              color: Colors.transparent, width: 1.0),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: appHeight * 0.05),
                  GestureDetector(
                    onTap: () {
                      // Validate input before updating
                      if (nameController.text.isEmpty) {
                        Get.snackbar(
                          "Error",
                          "Name cannot be empty.",
                          snackPosition: SnackPosition.TOP,
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                        return;
                      }

                      // Call the update method to update user data
                      pcontroller.updateUserData(
                        widget.userId,
                        nameController.text,
                        email,
                      );
                    },
                    child: Container(
                      height: appHeight * 0.06,
                      width: appWidth * 0.9,
                      decoration: BoxDecoration(
                          color: secondaryColor,
                          borderRadius: BorderRadius.circular(12.0)),
                      child: Center(
                        child: Text(
                          "Update",
                          style: GoogleFonts.poppins(
                              fontSize: appWidth * 0.05,
                              color: Colors.white,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
