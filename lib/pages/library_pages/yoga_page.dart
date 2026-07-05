import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/yoga_courses.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/yoga_slides.dart';
import 'package:yoga_and_diet/widgets/search_bar.dart';


class YogaPage extends StatefulWidget {
  const YogaPage({super.key});

  @override
  State<YogaPage> createState() => _YogaPageState();
}

class _YogaPageState extends State<YogaPage> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        body: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          SearchBarPage(),
          YogaSlides(),
          YogaCourses(),
        ],
      ),
    ));
  }
}
