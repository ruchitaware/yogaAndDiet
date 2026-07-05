import 'package:flutter/material.dart';
import 'package:yoga_and_diet/pages/home_pages/widgets/energy.dart';
import 'package:yoga_and_diet/pages/home_pages/widgets/workout_goal.dart';
import 'package:yoga_and_diet/pages/library_pages/yoga_page.dart';
import 'package:yoga_and_diet/pages/progress_pages/dashboard.dart';
import 'package:yoga_and_diet/services/localdb.dart';
import 'package:yoga_and_diet/utils/colors.dart';

class DailyGoal extends StatefulWidget {
  DailyGoal({super.key});

  @override
  State<DailyGoal> createState() => _DailyGoalState();
}

class _DailyGoalState extends State<DailyGoal> {
  int burntCal = 0;

  int workoutTime = 0, workoutGoal = 30;

  int? targetCal;

  // @override
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      height: 250,
      width: 400,
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(25),
        boxShadow: const [
          BoxShadow(color: Colors.white, offset: Offset(5, 5), blurRadius: 5)
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(25),
                      topLeft: Radius.circular(25)),
                  color: Colors.blue,
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
                  child: Row(
                    children: [
                      Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.0),
                          child: Icon(
                            Icons.track_changes,
                            color: Colors.white,
                          )),
                      Text(
                        "DAILY GOAL",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(),
              ),
              IconButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const DashBoard()));
                  },
                  icon: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.blue,
                    size: 16,
                  ))
            ],
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      " | Energy",
                      style: TextStyle(
                          color: orangeColor, fontWeight: FontWeight.w600),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 15.0,
                        right: 30,
                      ),
                      child: Row(
                        children: [
                          Text(
                            burntCal.toString(),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          Text(" / ${targetCal ?? 100} KCal"),
                          IconButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => EnergyGoal()));
                            },
                            color: primaryColor,
                            icon: const Icon(Icons.edit_note_outlined),
                          ),
                        ],
                      ),
                    ),
                    const Text(
                      " | Workout",
                      style: TextStyle(
                          color: secondaryColor, fontWeight: FontWeight.w600),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 15.0),
                      child: Row(
                        children: [
                          Text(
                            workoutTime.toString(),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          Text(" / $workoutGoal Min"),
                          IconButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => WorkoutGoal()));
                            },
                            icon: const Icon(Icons.edit_note_outlined),
                            color: primaryColor,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Image(
                image: AssetImage("assets/images/girl_yoga.png"),
                width: 123,
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: SizedBox(
              height: 45,
              width: 320,
              child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => YogaPage()));
                  },
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30))),
                  child: Text(
                    "Get Start",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  )),
            ),
          ),
        ],
      ),
    );
  }
}
