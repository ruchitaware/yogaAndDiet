import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:yoga_and_diet/pages/navigation/navigation_page.dart';
import 'package:yoga_and_diet/signing_pages/sign_in_google.dart';
import 'package:yoga_and_diet/signing_pages/sign_up_email.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class SignUpPage extends StatefulWidget {
  final gender, mainGoal, yogaLevel, focus;
  const SignUpPage({super.key, this.gender, this.mainGoal, this.yogaLevel, this.focus});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {


  Future<void> uploadData() async {
    String name = GoogleSignInController.user?.displayName ?? ' ';
    String email = GoogleSignInController.user?.email ?? ' ';
    String url = GoogleSignInController.user?.photoURL ?? ' ';

    FirebaseFirestore.instance
        .collection("Users")
        .doc(GoogleSignInController.user!.uid)
        .set({
      "name": name,
      "email": email,
      "profile_pic": url,
      "gender": widget.gender,
      "goal": widget.mainGoal,
      "focus_on": widget.focus,
      "level": widget.yogaLevel
    });

    log("Uploaded");
  }

  @override
  void initState(){
    super.initState();
    log("${widget.gender},  ${widget.mainGoal}, ${widget.yogaLevel}, ${widget.focus},");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 100.0, horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage("assets/images/signIn.png"),
              backgroundColor: Colors.grey,
            ),
            const SizedBox(
              height: 20,
            ),
            const Text("Get Started, Be Healthy",
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 23)),
            const SizedBox(
              height: 30,
            ),
            // Text("Create an account to save your practice record and get your personalized training and diet programs ! "),
            const Column(
              children: [
                Text("Create an account to save ",
                    style:
                        TextStyle(fontWeight: FontWeight.w400, fontSize: 16)),
                Text("your practice record and get personalized",
                    style:
                        TextStyle(fontWeight: FontWeight.w400, fontSize: 16)),
                Text(" training and diet programs ! ",
                    style:
                        TextStyle(fontWeight: FontWeight.w400, fontSize: 16)),
              ],
            ),
            const SizedBox(
              height: 50,
            ),
            Fields.customButton("Sign in with Email", () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => SignUpWithEmail(gender: widget.gender, mainGoal: widget.mainGoal, yogaLevel: widget.yogaLevel, focus: widget.focus,)));
            }),
            const SizedBox(
              height: 30,
            ),
            Fields.customButton("Sign in with Google", () async {
              try {
                final user = await GoogleSignInController.loginWithGoogle();
                if (user != null && mounted) {
                  uploadData();
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (context) => NavBar()));
                }
              } on FirebaseException catch (er) {
                log(er.code.toString());
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(er.message ?? "Something went wrong")));
              } catch (e) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(e.toString())));
              }
            }),
          ],
        ),
      ),
    );
  }
}
