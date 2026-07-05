import 'package:flutter/material.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/yoga_courses.dart';

class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Courses"),
      ),
      body: SingleChildScrollView(child: YogaCourses()),
    );
  }
}