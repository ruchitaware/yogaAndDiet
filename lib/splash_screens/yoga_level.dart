import 'package:flutter/material.dart';
import 'package:yoga_and_diet/splash_screens/focus.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class YogaLevel extends StatefulWidget {
  final gender, mainGoal;
  const YogaLevel({super.key, required this.gender, required this.mainGoal});

  @override
  State<YogaLevel> createState() => _YogaLevelState();
}

class _YogaLevelState extends State<YogaLevel> {
  String yogaLevel = 'None';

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
                  Image(image: AssetImage('assets/images/woman_yoga.png'), height: 250,),
                  const SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      yogaLevel = 'Beginner';
                    },
                    child: Text("Beginner"),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      fixedSize: Size(300, 50),
                      textStyle: TextStyle(fontSize: 20)
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      yogaLevel = 'Intermediate';
                    },
                    child: Text("Intermediate"),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      fixedSize: Size(300, 50),
                      textStyle: TextStyle(fontSize: 20)
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      yogaLevel = 'Advanced';
                    },
                    child: Text("Advanced"),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      fixedSize: Size(300, 50),
                      textStyle: TextStyle(fontSize: 20)
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  Fields.customButton(
                    "Continue",
                    () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => FocusArea(gender: widget.gender, mainGoal: widget.mainGoal, yogaLevel: yogaLevel,)));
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
