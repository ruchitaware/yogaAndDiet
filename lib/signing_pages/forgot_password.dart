import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:yoga_and_diet/signing_pages/login_in_email.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forgot Password"),
        foregroundColor: Colors.black,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Fields.customTextFields(
                emailController, "Email","Enter your Email", Icons.email, false),
            const SizedBox(
              height: 20,
            ),
            Fields.customButton("Reset Password", () {
              forgotPassword(emailController.text.toString());
            })
          ],
        ),
      ),
    );
  }

  forgotPassword(String email) async {
    if (email == "") {
      Fields.customAlertBox(context, "Enter an Email to Reset Password");
    } else {
      FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      Navigator.popUntil(context, (route) => route.isFirst);
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const LoginWithEmail()));
    }
  }
}
