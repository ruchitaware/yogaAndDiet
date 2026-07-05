// import 'dart:developer';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class EditProfile extends StatefulWidget {
//   const EditProfile({super.key});

//   @override
//   State<EditProfile> createState() => _EditProfileState();
// }

// class _EditProfileState extends State<EditProfile> {
//   final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

//   String myUsername = '';

//   String profileUrl = '';

//   String myEmail = '';

//   String gender = '';

//   String goal = '';

//   String level = '';

//   String focus = '';

//   bool isLoading = true;

//   // late var img = NetworkImage(profileUrl);
//   @override
//   void initState() {
//     super.initState();
//     _getdata();
//   }

//   void _getdata() async {
//     final user = _firebaseAuth.currentUser;
//     try {
//       FirebaseFirestore.instance
//           .collection('Users')
//           .doc(user!.uid)
//           .snapshots()
//           .listen((userData) {
//         if (userData.exists) {
//           setState(() {
//             myUsername = userData.data()!['name'] ?? '';
//             myEmail = userData.data()!['email'] ?? '';
//             focus = userData.data()!['focus_on'] ?? '';
//             gender = userData.data()!['gender'] ?? '';
//             level = userData.data()!['level'] ?? '';
//             profileUrl = userData.data()!['profile_pic'];
//             isLoading = false;
//           });
//           // print('this is: $isLoading');
//         } else {
//           setState(() {
//             isLoading = true;
//           });
//         }
//       });
//     } on FirebaseException catch (ex) {
//       log(ex.code.toString());
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20),
//               child: Center(
//                   child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 18.0),
//                     child: CircleAvatar(
//                       backgroundColor: Colors.grey,
//                       radius: 80,
//                       backgroundImage: NetworkImage(profileUrl),
//                     ),
//                   ),
//                   SizedBox(height: 20,),
//                   IconButton(onPressed: (){

//                   }, icon: Icon(Icons.edit), alignment: Alignment.centerLeft,),
//                   SizedBox(height: 20,),
//                   dtInput(title: "Name", data: myUsername),
//                   dtInput(title: "Email", data: myEmail),
//                   dtInput(title: "Gender", data: gender),
//                   dtInput(title: "Goal", data: focus),
//                   dtInput(title: "Yoga Level", data: level),
//                 ],
//               )),
//             ),
//     );
//   }
// }

// class dtInput extends StatelessWidget {
//   String title, data;
//   dtInput({super.key, required this.title, required this.data});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//                     padding: const EdgeInsets.symmetric(horizontal:2.0, vertical: 10),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Text(
//                           "$title : ",
//                           style: const TextStyle(
//                               fontSize: 20, fontWeight: FontWeight.bold),
//                         ),
//                         Text(
//                           data,
//                           style: const TextStyle(
//                               fontSize: 20, fontWeight: FontWeight.bold),
//                         ),
//                       ],
//                     ),
//                   );
//   }
// }