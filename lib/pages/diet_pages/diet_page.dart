import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:yoga_and_diet/pages/diet_pages/screens/search_screen.dart';

class DietPage extends StatefulWidget {
  const DietPage({super.key});

  @override
  State<DietPage> createState() => _DietPageState();
}

class _DietPageState extends State<DietPage> {
  @override
  Widget build(BuildContext context) {
     return  Scaffold(
      body: SearchScreen()
    );
  }
}