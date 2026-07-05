import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:yoga_and_diet/signing_pages/otp_verify.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class PhoneVerify extends StatefulWidget {
  const PhoneVerify({super.key});

  @override
  State<PhoneVerify> createState() => _PhoneVerifyState();
}

class _PhoneVerifyState extends State<PhoneVerify> {
  TextEditingController mobileController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
            appBar: AppBar(
              title: const Text("Phone Number Verification"),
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
                      mobileController,
                      "Enter mobile number",
                      "Mobile Number",
                      Icons.phone,
                      false),
                  const SizedBox(
                    height: 20,
                  ),
                  Fields.customButton("Send OTP", () {
                    phoneSignIn();
                  }),
                ],
              ),
            ),
          );
  }

  Future phoneSignIn() async {
    // showDialog(context: context, builder: (context){
    //   return Center(child: CircularProgressIndicator(),);
    // });

    try {
      await FirebaseAuth.instance.verifyPhoneNumber(
          verificationCompleted: (PhoneAuthCredential credential) {},
          verificationFailed: (FirebaseAuthException ex) {},
          codeSent: (String verificationid, int? resendtoken) {
            Navigator.popUntil(context, (route) => route.isFirst);
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => OTPScreen(
                          verificationid: verificationid,
                        )));
          },
          codeAutoRetrievalTimeout: (String verificationId) {},
          phoneNumber: mobileController.text.toString());
    } on FirebaseAuthException catch (ex) {
      Fields.customAlertBox(context, ex.toString());
    }

    // Navigator.pop(context);
  }
}
