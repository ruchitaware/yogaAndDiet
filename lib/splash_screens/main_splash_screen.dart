import 'dart:async';

import 'package:flutter/material.dart';
import 'package:yoga_and_diet/splash_screens/first_splash_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds:3), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => FirstSplashScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.0, vertical: 80),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image(image: AssetImage('assets/icons/logo.png'), height: 200,),
                Text("GlowGroove")
              ]),
        ),
      ),
    );
  }

}