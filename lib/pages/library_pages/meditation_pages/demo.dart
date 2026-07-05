import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:yoga_and_diet/models/yoga_api.dart';

class Demo extends StatefulWidget {
  final String yogaKey, name, desc;

  const Demo({super.key, required this.yogaKey, required this.name, required this.desc});

  @override
  State<Demo> createState() => _DemoState();
}

class _DemoState extends State<Demo> {
@override
  void initState() {
    super.initState();
    readAllCat();
  }

  late List<dynamic> allCategories = [];

  List<dynamic> poses = [];

  bool isLoading = true;

  Future readAllCat() async {
    allCategories = await ApiService.getCategory();
    setState(() {
      isLoading = false;
      poses = allCategories[1]["poses"];
      log(poses[0].toString() + " " + widget.name);
      // log(allCategories[int.parse(widget.yogaKey)]["poses"].length + " ");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            width: 400,
            height: 800,
            child: Text("Hello" + allCategories[int.parse(widget.yogaKey)]["poses"].toString(),style: TextStyle(fontSize: 10),),
          ),
        ),
      ),
    );
  }
}