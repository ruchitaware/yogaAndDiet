import 'package:flutter/material.dart';
import 'package:yoga_and_diet/pages/home_pages/widgets/courses.dart';
import 'package:yoga_and_diet/pages/home_pages/widgets/daily.dart';
import 'package:yoga_and_diet/pages/home_pages/widgets/daily_goal.dart';
import 'package:yoga_and_diet/pages/home_pages/widgets/recent_programs.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          DailyGoal(),
          const RecentPrograms(),
          const DailyCalendar(),
          const Courses(),
        ],
      ),
    );
  }
}
