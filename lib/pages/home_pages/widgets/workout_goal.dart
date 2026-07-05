import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:yoga_and_diet/services/localdb.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class WorkoutGoal extends StatefulWidget {
  const WorkoutGoal({super.key});

  int? get currentValue => null;

  @override
  State<WorkoutGoal> createState() => _WorkoutGoalState();
}

class _WorkoutGoalState extends State<WorkoutGoal> {
  int currentValue = 10;

  List goal = [
    10,
    15,
    20,
    25,
    30,
    35,
    40,
    45,
    50,
    55,
    60,
    65,
    70,
    75,
    80,
    85,
    90,
    95,
    100,
    105,
    110,
    115,
    120
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20),
            child: TextButton(
              child: const Text("Cancel"),
              onPressed: () {
                Navigator.pop(context, currentValue);
              },
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  "Workout Goal",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "Set up a goal to achieve every day",
                  style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 16,
                      fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  height: 440,
                  child: ListWheelScrollView.useDelegate(
                    itemExtent: 100,
                    perspective: 0.002,
                    physics: FixedExtentScrollPhysics(),
                    magnification: 5,
                    squeeze: 1,
                    onSelectedItemChanged: (value) =>
                        currentValue = goal[value],
                    childDelegate: ListWheelChildBuilderDelegate(
                        builder: (context, index) => Text(
                              goal[index].toString(),
                              style:
                                  TextStyle(color: Colors.black, fontSize: 50),
                            ),
                        childCount: goal.length),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Fields.customButton("Save", () { 
                  LocalDB.workout_goal = currentValue;
                  Navigator.pop(context);
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
