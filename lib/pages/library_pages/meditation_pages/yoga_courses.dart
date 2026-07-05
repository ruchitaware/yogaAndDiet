import 'package:flutter/material.dart';
import 'package:yoga_and_diet/models/yoga_api.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/course_card.dart';

class YogaCourses extends StatefulWidget {
  const YogaCourses({super.key});

  @override
  State<YogaCourses> createState() => _YogaCoursesState();
}

class _YogaCoursesState extends State<YogaCourses> {
  List<dynamic> _pose = [];
  bool isLoading = true;

  Future<void> getPoses() async {
    _pose = await ApiService.getCategory();
    isLoading = false;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getPoses(),
      builder: (context, snapshot) => GridView.count(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        crossAxisCount: 2,
        crossAxisSpacing: 0,
        mainAxisSpacing: 0,
        children: List.generate(
          _pose.length,
          (index) {
            return Center(
              child: CourseCard(
                yogaKey: ((_pose[index]['id'])-1).toString(),
                name: _pose[index]['category_name'],
                desc: _pose[index]['category_description'],
              ),
            );
          },
        ),
      ),
    );
  }
}


