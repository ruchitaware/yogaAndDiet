import 'package:flutter/material.dart';
import 'package:yoga_and_diet/pages/home_pages/widgets/program_class.dart';
import 'package:yoga_and_diet/utils/colors.dart';
import 'package:yoga_and_diet/utils/fitness_program.dart';

class RecentPrograms extends StatelessWidget {
  const RecentPrograms({super.key});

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
                'Recent Programs',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600, color: secondaryColor),
              ),
              TextButton(
                onPressed: (){},
                child: const Text("More", style: TextStyle(color: primaryColor2),)
              ),
            ],
          ),
        ),
        SizedBox(
          width: double.infinity,
          height: 100,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            scrollDirection: Axis.horizontal,
            itemCount: fitnessPrograms.length,
            itemBuilder: (context, index) {
              return Program(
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

