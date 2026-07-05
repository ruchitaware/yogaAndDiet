import 'dart:async';

import 'package:flutter/material.dart';
import 'package:yoga_and_diet/splash_screens/gender.dart';
import 'package:yoga_and_diet/utils/colors.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const GenderPage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: primaryColor2.withOpacity(0.3)
            // image: DecorationImage(
            //   image: AssetImage("assets/images/yoga_bg.png"),
            //   fit: BoxFit.cover,
            //   opacity: 0.4,
            // ),
          ),
          child: DefaultTextStyle(
            style: const TextStyle(
                fontSize: 23, fontWeight: FontWeight.w600, color: Colors.black),
            child: Padding(
              padding: const EdgeInsets.only(top:70.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 300,
                    height: 400,
                    decoration: const BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.rectangle,
                      // border: Border.all(color: primaryColor),
                      image: DecorationImage(image:  AssetImage("assets/images/hello.png"))
                    ),
                    child: const Text("")
                  ),
                  const SizedBox(
                    height: 150,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("Hi there,"),
                        Text("I'm your personal yoga coach!"),
                        Text("I will ask you some "),
                        Text("questions to design a "),
                        Text("personalized plan."),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )),
    );
  }
}
