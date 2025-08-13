import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quotes_studio/View/Home%20Screen/view.dart';
import 'View/Splash Screen/view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: "AIzaSyCcIA11bOLnO2m2KSZZqEhrR8vKm4PulBM",
          appId: "1:823397097188:android:a57926150e7de2bc18d6f1",
          messagingSenderId: "823397097188",
          projectId: "quotes-studio-fa916",
      ));
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {

  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  User? user;
  @override
  void initState() {
    user=FirebaseAuth.instance.currentUser;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return  GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: user!=null?const HomeScreen():const SplashScreen(),
      // home: PostQuoteScreen(),
    );
  }
}

















