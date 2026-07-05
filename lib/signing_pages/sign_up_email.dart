import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:yoga_and_diet/pages/navigation/navigation_page.dart';
import 'package:yoga_and_diet/signing_pages/login_in_email.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignUpWithEmail extends StatefulWidget {
  final gender, mainGoal, yogaLevel, focus;

  const SignUpWithEmail({super.key, this.gender, this.mainGoal, this.yogaLevel, this.focus});

  @override
  State<SignUpWithEmail> createState() => _SignUpWithEmailState();
}

class _SignUpWithEmailState extends State<SignUpWithEmail> {
  TextEditingController namecontrollerr = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  bool? isChecked = false;
  File? pickedImage;

    showProfilePicker() {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Pick Image"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  onTap: () {
                    pickImage(ImageSource.gallery);
                    Navigator.pop(context);
                  },
                  leading: const Icon(Icons.image),
                  iconColor: Colors.blue,
                  title: const Text("Gallery"),
                ),
                ListTile(
                  onTap: () {
                    pickImage(ImageSource.camera);
                    Navigator.pop(context);
                  },
                  leading: const Icon(Icons.camera_alt),
                  iconColor: Colors.blue,
                  title: const Text("Camera"),
                )
              ],
            ),
          );
        });
  }

  pickImage(ImageSource imageSource) async {
    try {
      final photo = await ImagePicker().pickImage(source: imageSource);

      if (photo == null) return;

      final tempImage = File(photo.path);
      // log(tempImage.toString());

      setState(() {
        pickedImage = tempImage;
      });
    } catch (ex) {
      log(ex.toString());
    }
  }

  signIn(String name, String email, String password, context) async {
    if (name == '' || email == '' || password == '') {
      Fields.customAlertBox(context, "Enter all the required fields !");
    } else {
      if (isChecked! == false) {
        Fields.customAlertBox(context, "Please agree the terms and conditions");
      } else {
        if (pickedImage == null) {
          Fields.customAlertBox(context, "Please choose the profile pic");
        } else {
          // ignore: unused_local_variable
          UserCredential? userCredential;
          try {
            userCredential = await FirebaseAuth.instance
                .createUserWithEmailAndPassword(
                    email: email, password: password)
                .then((value) {
              uploadData();
              // Timer(Duration(seconds: 2), (){
              // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const PhoneVerify()));
              // });
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const NavBar()));
              return null;
            });
          } on FirebaseException catch (ex) {
            log(ex.code.toString());
            Fields.customAlertBox(context, ex.code.toString());
          }
        }
      }
    }
  }

  Future<void> uploadData() async {
    String name = namecontrollerr.text.trim();
    String email = emailcontroller.text.trim();
    final user = FirebaseAuth.instance.currentUser;

    UploadTask uploadTask =FirebaseStorage.instance.ref().child("Profile Pics").child(name).putFile(pickedImage!);
    TaskSnapshot taskSnapshot =await uploadTask;
    String url = await taskSnapshot.ref.getDownloadURL();

    FirebaseFirestore.instance
        .collection("Users")
        .doc(user!.uid)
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sign Up"),
        foregroundColor: Colors.black,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 20,
              ),
              const Text(
                "Create your account",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {
                    showProfilePicker();
                  },
                  child: pickedImage != null
                      ? CircleAvatar(
                          radius: 70,
                          backgroundImage: FileImage(pickedImage!),
                        )
                      : const CircleAvatar(
                          radius: 70,
                          backgroundColor: Colors.grey,
                          child: Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 70,
                          ),
                        ),
                ),
              ),
              Fields.customTextFields(namecontrollerr, "Name",
                  "Enter your name", Icons.person, false),
              Fields.customTextFields(
                  emailcontroller, "Email", "Enter email", Icons.email, false),
              Fields.customTextFields(passwordcontroller, "Password",
                  "Enter password", Icons.security, true),
              const SizedBox(
                height: 20,
              ),
              Fields.customButton("Sign up", () {
                signIn(namecontrollerr.text.trim(), emailcontroller.text.trim(),
                    passwordcontroller.text.trim(), context);
              }),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account?",
                      style: TextStyle(fontSize: 15)),
                  TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const LoginWithEmail()));
                      },
                      child:
                          const Text("Login", style: TextStyle(fontSize: 15))),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Checkbox(
                      value: isChecked,
                      tristate: false,
                      onChanged: (bool? checked) {
                        setState(() {
                          isChecked = checked;
                        });
                      }),
                  const Flexible(
                      child: Text(
                          "* I agree to the Terms of Service and Privacy Policy",
                          style: TextStyle(fontSize: 15))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
