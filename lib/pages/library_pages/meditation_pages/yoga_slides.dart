import 'package:flutter/material.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/yoga_library.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/yoga_programs.dart';
import 'package:yoga_and_diet/utils/colors.dart';
import 'package:yoga_and_diet/utils/fitness_program.dart';

class YogaSlides extends StatelessWidget {
  const YogaSlides({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(
            bottom: 10,
            left: 25,
            right: 25,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Start Workout',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: secondaryColor),
              ),
              TextButton(
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => YogaLibrary()));
                },
                child: const Text("More", style: TextStyle(fontSize: 16,color: primaryColor2),)
              ),
            ],
          ),
        ),
        SizedBox(
          width: double.infinity,
          height: 250,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            scrollDirection: Axis.horizontal,
            itemCount: fitnessPrograms.length,
            itemBuilder: (context, index) {
              return YogaProgram(
                program: fitnessPrograms[index],
                index: index,
              );
            },
            separatorBuilder: (context, index) => const SizedBox(width: 20),
          ),
        )
      ],
    );
  }
}