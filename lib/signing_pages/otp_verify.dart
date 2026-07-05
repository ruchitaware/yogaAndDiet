import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:yoga_and_diet/pages/navigation/navigation_page.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class OTPScreen extends StatefulWidget {
  final String verificationid;
  const OTPScreen({super.key, required this.verificationid});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("OTP Verify"),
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
                otpController, "OTP","Enter OTP code", Icons.verified, false),
            const SizedBox(
              height: 20,
            ),
            Fields.customButton("Verify OTP", () async {
              try {
                PhoneAuthCredential credential = PhoneAuthProvider.credential(
                    verificationId: widget.verificationid,
                    smsCode: otpController.text.toString());
                FirebaseAuth.instance 
                    .signInWithCredential(credential)
                    .then((value) {
                  Navigator.popUntil(context, (route) => route.isFirst);
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (context) => const NavBar()));
                });
              }on FirebaseException catch (ex) {
                log(ex.toString());
              }
            })
          ],
        ),
      ),
    );
  }
}
