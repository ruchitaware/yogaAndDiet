import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:yoga_and_diet/signing_pages/sign_up.dart';
import 'package:yoga_and_diet/utils/colors.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class FocusArea extends StatefulWidget {
  final gender, mainGoal, yogaLevel;

  const FocusArea({super.key, required this.gender,required this.mainGoal,required this.yogaLevel});

  @override
  State<FocusArea> createState() => _FocusAreaState();
}

class _FocusAreaState extends State<FocusArea> {
  String focus = 'None';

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
            Padding(
              padding: const EdgeInsets.only(
                  top: 0.0, left: 20, right: 20, bottom: 20),
              child: Column(
                children: [
                  const Align(
                    alignment: Alignment.center,
                    child: Text(
                      "WHICH AREAS DO YOU WANT TO FOCUS ON?",
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      InkWell(
                          onTap: () {
                            focus = 'Arms and Shoulders';
                          },
                          child: AreaCard(area: "Arms and Shoulders", gender: widget.gender, mainGoal: widget.mainGoal, yogaLevel: widget.yogaLevel,)),
                      InkWell(
                          onTap: () {
                            focus = 'Chest';
                          },
                          child: AreaCard(area: "Chest", gender: widget.gender, mainGoal: widget.mainGoal, yogaLevel: widget.yogaLevel,)),
                      InkWell(
                          onTap: () {
                            focus = 'Belly';
                          },
                          child: AreaCard(area: "Belly", gender: widget.gender, mainGoal: widget.mainGoal, yogaLevel: widget.yogaLevel,)),
                      InkWell(
                          onTap: () {
                            focus = 'Butt';
                          },
                          child: AreaCard(area: "Butt", gender: widget.gender, mainGoal: widget.mainGoal, yogaLevel: widget.yogaLevel,)),
                      InkWell(
                          onTap: () {
                            focus = 'Legs';
                          },
                          child: AreaCard(area: "Legs", gender: widget.gender, mainGoal: widget.mainGoal, yogaLevel: widget.yogaLevel,)),
                      InkWell(
                          onTap: () {
                            focus = 'Back';
                          },
                          child: AreaCard(area: "Back", gender: widget.gender, mainGoal: widget.mainGoal, yogaLevel: widget.yogaLevel,)),
                      InkWell(
                          onTap: () {
                            focus = 'Full Body';
                          },
                          child: AreaCard(area: "Full Body", gender: widget.gender, mainGoal: widget.mainGoal, yogaLevel: widget.yogaLevel,)),
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Fields.customButton(
                    "Continue",
                    () {
                      log(focus);
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SignUpPage(
                                gender: widget.gender,
                                mainGoal: widget.mainGoal,
                                yogaLevel: widget.yogaLevel,
                                focus: focus,
                              )));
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

class AreaCard extends StatefulWidget {
  final area;
  final gender, mainGoal, yogaLevel;

  const AreaCard({super.key, required this.area, this.gender, this.mainGoal, this.yogaLevel});

  @override
  State<AreaCard> createState() => _AreaCardState();
}

class _AreaCardState extends State<AreaCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(7.0),
      child: Container(
        width: 200,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: primaryColor3.withOpacity(0.3),
        ),
        alignment: Alignment.center,
        child: TextButton(
            style: TextButton.styleFrom(
              fixedSize: const Size(200, 60),
            ),
            child: Text(
              widget.area,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            onPressed: () {
              Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SignUpPage(
                                gender: widget.gender,
                                mainGoal: widget.mainGoal,
                                yogaLevel: widget.yogaLevel,
                                focus: widget.area,
                              )));
            }),
      ),
    );
  }
}
