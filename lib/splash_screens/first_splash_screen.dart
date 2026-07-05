import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yoga_and_diet/pages/navigation/navigation_page.dart';
import 'package:yoga_and_diet/splash_screens/intro_screen.dart';
import 'package:yoga_and_diet/utils/global_variables.dart';
// import 'package:yoga_and_diet/pages/navigation/navigation_page.dart';
// import 'package:yoga_and_diet/signing_pages/sign_up.dart';

class FirstSplashScreen extends StatefulWidget {
  const FirstSplashScreen({super.key});

  @override
  State<FirstSplashScreen> createState() => _FirstSplashScreenState();
}

class _FirstSplashScreenState extends State<FirstSplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds:3), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => Controllers.user != null ? const NavBar() : const IntroScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage("assets/images/start.jpg"))),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.0, vertical: 80),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              textDirection: TextDirection.ltr,
              children: [
                Text("Do Yoga",
                    style:
                        GoogleFonts.acme(textStyle: TextStyle(fontSize: 30)),),
                Text(
                  "Be Healthy",
                  style: GoogleFonts.aladin(textStyle: TextStyle(fontSize: 60, fontWeight: FontWeight.w500)),
                ),
              ]),
        ),
      ),
    );
  }
}
