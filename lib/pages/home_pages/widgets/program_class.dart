import 'package:flutter/material.dart';
import 'package:yoga_and_diet/utils/colors.dart';
import 'package:yoga_and_diet/utils/fitness_program.dart';

class Program extends StatelessWidget {
  final FitnessProgram program;
  final index;

  const Program({
    super.key,
    required this.program, this.index,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
      },
      child: Container(
        height: 100,
        width: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(
            image: program.image,
            fit: BoxFit.cover,
          ),
        ),
        alignment: Alignment.bottomLeft,
        padding: const EdgeInsets.all(15),
        child: DefaultTextStyle.merge(
          style: TextStyle(
            color: index%2 == 0 ? Colors.white : secondaryColor,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(program.name),
              Row(
                children: [
                  Text(program.cals),
                  const SizedBox(width: 15),
                  Icon(
                    Icons.timer,
                    size: 10,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 5),
                  Text(program.time),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
