import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:yoga_and_diet/signing_pages/phone_verify.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class PhoneCheck extends StatelessWidget {
  const PhoneCheck({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Center(
            child: Text("Please verify your mobile number"),
          ),
          Fields.customButton("Veriy Phone Number", () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const PhoneVerify()));
          }),
        ],
      ),
    );
  }
}
