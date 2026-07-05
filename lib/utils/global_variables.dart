import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:yoga_and_diet/models/yoga_api.dart';
import 'package:yoga_and_diet/pages/diet_pages/diet_page.dart';
import 'package:yoga_and_diet/pages/home_pages/home_page.dart';
import 'package:yoga_and_diet/pages/library_pages/yoga_page.dart';
import 'package:yoga_and_diet/pages/profile_pages/profile_page.dart';
import 'package:yoga_and_diet/pages/progress_pages/progress_page.dart';


class Controllers{
  static User? user = FirebaseAuth.instance.currentUser;
}


List<Widget> bottomNavigationBarItem = [
  const HomePage(),
  const YogaPage(),
  const DietPage(),
  const ProgressPage(),
  const ProfilePage()
];


List notify = [];

List<Image> catImages = const[
  // "assets/images/77eba4632dd90bc917a117c484f5520c.jpg",
  // "assets/images/seated.jpeg",
  // "assets/images/strength.jpg"
  // "assets/images/cobra-pose-the-pose.png",
  // "assets/images/bow-pose-yoga-2.jpg",
  // "assets/images/forwardBend.jpg",
  // "assets/images/hip.jpg",
  // "assets/images/standing.jpg",
  // "assets/images/restorative.jpeg",
  // "assets/images/yoga-strong-blog_a6d7d6ca-e6de-424b-8289-e116dd2cb2e9_1950x.png",
  // "assets/images/Yoga-For-Abs-GettyImages-1325708886-2000-9ec8e03309314a299c311248b0b6c8f3.jpg",
  // "assets/images/yoga-inversions-beginners.png"

  Image(image: AssetImage("assets/images/77eba4632dd90bc917a117c484f5520c.jpg"), fit: BoxFit.cover,),
  Image(image: AssetImage("assets/images/seated.jpeg"), fit: BoxFit.cover,),
  Image(image: AssetImage("assets/images/strength.jpg"), fit: BoxFit.cover,),
  Image(image: AssetImage("assets/images/cobra-pose-the-pose.png"), fit: BoxFit.cover,),
  Image(image: AssetImage("assets/images/bow-pose-yoga-2.png"), fit: BoxFit.cover,),
  Image(image: AssetImage("assets/images/forwardBend.jpg"), fit: BoxFit.cover,),
  Image(image: AssetImage("assets/images/hip.jpg"), fit: BoxFit.cover,),
  Image(image: AssetImage("assets/images/standing.jpg"), fit: BoxFit.cover,),
  Image(image: AssetImage("assets/images/restorative.jpeg"), fit: BoxFit.cover,),
  Image(image: AssetImage("assets/images/yoga-strong-blog_a6d7d6ca-e6de-424b-8289-e116dd2cb2e9_1950x.png"), fit: BoxFit.cover,),
  Image(image: AssetImage("assets/images/Yoga-For-Abs-GettyImages-1325708886-2000-9ec8e03309314a299c311248b0b6c8f3.jpg"), fit: BoxFit.cover,),
  Image(image: AssetImage("assets/images/yoga-inversions-beginners.png"), fit: BoxFit.cover,),
];