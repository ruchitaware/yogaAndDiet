import 'package:flutter/material.dart';
import 'package:yoga_and_diet/splash_screens/focus.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class Height extends StatefulWidget {
  final gender, mainGoal, yogaLevel;

  const Height({super.key, this.gender, this.mainGoal, this.yogaLevel});

  @override
  State<Height> createState() => _HeightState();
}

class _HeightState extends State<Height> {
  @override
 Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage("assets/images/yoga_bg.png"),
              opacity: 0.4),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 0.0, vertical: 10),
              child: TextButton(
                child: const Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(
                  top: 0.0, left: 20, right: 20, bottom: 50),
              child: Column(
                children: [
                  const Align(
                    alignment: Alignment.center,
                    child: Text(
                      "WHAT'S YOUR YOGA LEVEL?",
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  
                  const SizedBox(
                    height: 40,
                  ),
                  Fields.customButton(
                    "Continue",
                    () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => FocusArea(gender: widget.gender, mainGoal: widget.mainGoal, yogaLevel: widget.yogaLevel,)));
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}