import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:yoga_and_diet/services/localdb.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class EnergyGoal extends StatefulWidget {
  const EnergyGoal({super.key});

  int? get currentValue => null;

  @override
  State<EnergyGoal> createState() => _EnergyGoalState();
}

class _EnergyGoalState extends State<EnergyGoal> {
  int currentValue = 10;

  List goal = [50, 100, 150, 200, 250, 300, 350, 400, 450, 500];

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
                Navigator.pop(context);
              },
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  "Energy Goal",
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
                  LocalDB.energyTarget = currentValue;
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


//  NumberPicker(
//                           value: _currentValue,
//                           minValue: 10,
//                           maxValue: 100,
//                           axis: Axis.vertical,
//                           itemHeight: 40,
//                           itemWidth: 50,
//                           itemCount: 8,
//                           onChanged: (value) =>
//                               setState(() => _currentValue = value),
//                           selectedTextStyle: TextStyle(
//                               color: Colors.black,
//                               fontSize: 100,
//                               fontWeight: FontWeight.w500),
//                           textStyle: TextStyle(
//                               color: Colors.grey,
//                               fontSize: 40,
//                               fontWeight: FontWeight.w500),
//                         ),