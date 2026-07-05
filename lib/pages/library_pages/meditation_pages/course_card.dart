import 'package:flutter/material.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/start_page.dart';
import 'package:yoga_and_diet/utils/colors.dart';

class CourseCard extends StatelessWidget {
  final String yogaKey, name, desc;

  const CourseCard({
    super.key,
    required this.yogaKey,
    required this.name,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Startup(yogaKey: yogaKey, name: name, desc: desc)));
      },
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15), color: primaryColor),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 0),
          child: DefaultTextStyle.merge(
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                    margin: const EdgeInsets.all(3),
                    width: 110,
                    height: 30,
                    alignment: Alignment.center,
                    child: Wrap(children: [
                      Text(
                        name,
                        textAlign: TextAlign.center,
                      )
                    ])),
                const Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 15,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
