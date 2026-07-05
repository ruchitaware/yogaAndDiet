import 'package:flutter/material.dart';
import 'package:yoga_and_diet/splash_screens/yoga_level.dart';
import 'package:yoga_and_diet/utils/colors.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class GoalPage extends StatefulWidget {
  final gender;
  const GoalPage({super.key, required this.gender});

  @override
  State<GoalPage> createState() => _GoalPageState();
}

class _GoalPageState extends State<GoalPage> {
  String goal = 'None';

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
                      "WHAT'S YOUR MAIN GOAL?",
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(
                    height: 60,
                  ),
                  Container(
                    height: 400,
                    child: GridView.count(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      children: [
                        InkWell(
                          onTap: () {
                            goal = 'Lose Weight';
                          },
                          child: const GoalCard(goal: "Lose Weight", image: "assets/images/Lose-Weight-removebg-preview.png",)),
                        InkWell(
                          onTap: () {
                            goal = 'Flexibility';
                          },
                          child: const GoalCard(goal: "Flexibility", image: "assets/images/goal3.png",)),
                        InkWell(
                          onTap: () {
                            goal = 'Get Fitter';
                          },
                          child: const GoalCard(goal: "Get Fitter", image: "assets/images/fitness.png",)),
                        InkWell(
                          onTap: () {
                            goal = 'Relieve Stress';
                          },
                          child: const GoalCard(goal: "Relieve Stress", image: "assets/images/relief.png",)),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  Fields.customButton(
                    "Continue",
                    () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => YogaLevel(
                                  gender: widget.gender, mainGoal: goal)));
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

class GoalCard extends StatefulWidget {
  final String goal, image;
  const GoalCard({super.key, required this.goal, required this.image});

  @override
  State<GoalCard> createState() => _GoalCardState();
}

class _GoalCardState extends State<GoalCard> {
  String mainGoal = '';

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
          image: AssetImage(widget.image),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          widget.goal,
          textAlign: TextAlign.start,
          style: const TextStyle(
              fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
