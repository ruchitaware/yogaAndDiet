// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:yoga_and_diet/pages/navigation/navigation_page.dart';
// import 'package:yoga_and_diet/signing_pages/login_in_email.dart';
// import 'package:yoga_and_diet/signing_pages/sign_up.dart';

// class CheckUserPage extends StatefulWidget {
//   const CheckUserPage({super.key});

//   @override
//   State<CheckUserPage> createState() => _CheckUserPageState();
// }

// class _CheckUserPageState extends State<CheckUserPage> {
//   @override
//   Widget build(BuildContext context) {
//     return checkuser();
//   }

//   checkuser(){
//     final user = FirebaseAuth.instance.currentUser;
//     if(user != null){
//       return const NavBar();
//     }
//     else{
//       return const SignUpPage();
//     }
//   }
// }