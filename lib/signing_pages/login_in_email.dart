import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:yoga_and_diet/pages/navigation/navigation_page.dart';
import 'package:yoga_and_diet/signing_pages/forgot_password.dart';
import 'package:yoga_and_diet/signing_pages/sign_up.dart';
import 'package:yoga_and_diet/splash_screens/intro_screen.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class LoginWithEmail extends StatefulWidget {
  const LoginWithEmail({super.key});

  @override
  State<LoginWithEmail> createState() => _LoginWithEmailState();
}

class _LoginWithEmailState extends State<LoginWithEmail> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  login(String email, String password, context) async {
    if (email == '' || password == '') {
      return Fields.customAlertBox(context, "Enter all required fields");
    } else {
      // ignore: unused_local_variable
      UserCredential? userCredential;
      try {
        userCredential = await FirebaseAuth.instance
            .signInWithEmailAndPassword(email: email, password: password)
            .then((value) {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) => const NavBar()));
          return null;
        });
      } on FirebaseAuthException catch (ex) {
        Fields.customAlertBox(context, ex.code.toString());
        log(ex.code.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 50,
                ),
                const CircleAvatar(
                  radius: 80,
                  backgroundColor: Colors.transparent,
                  foregroundImage: AssetImage("assets/icons/logo.png"),
                ),
                const SizedBox(
                  height: 50,
                ),
                const Text(
                  "Login",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 20,
                ),
                Fields.customTextFields(emailcontroller, "Email", "Enter email",
                    Icons.email, false),
                Fields.customTextFields(passwordcontroller, "Password",
                    "Enter password", Icons.security, true),
                const SizedBox(
                  height: 20,
                ),
                TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const ForgotPasswordPage()));
                    },
                    child: const Text("Forgot your password?")),
                const SizedBox(
                  height: 60,
                ),
                Fields.customButton(
                  "Login",
                  () {
                    login(emailcontroller.text.trim(),
                        passwordcontroller.text.trim(), context);
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account?",
                        style: TextStyle(fontSize: 15)),
                    TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const IntroScreen()));
                        },
                        child: const Text("Sign Up",
                            style: TextStyle(fontSize: 15))),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
