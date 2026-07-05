import 'package:flutter/material.dart';
import 'package:yoga_and_diet/pages/progress_pages/dashboard.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  @override
  Widget build(BuildContext context) {
     return const Scaffold(
      body: DashBoard(),
    );
  }
}