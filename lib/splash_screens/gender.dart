import 'package:flutter/material.dart';
import 'package:yoga_and_diet/splash_screens/main_goal.dart';
import 'package:yoga_and_diet/utils/colors.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class GenderPage extends StatefulWidget {
  const GenderPage({super.key});

  @override
  State<GenderPage> createState() => _GenderPageState();
}

class _GenderPageState extends State<GenderPage> {
  String gender = 'Prefer not to Say';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage("assets/images/yoga_bg.png"),
              opacity: 0.4),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 80.0, left: 30, right: 30, bottom: 50),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "WHAT IS YOUR GENDER?",
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold,),
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                width: 350,
                height: 80,
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: const BorderRadius.all(Radius.circular(20))),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5.0, vertical: 10),
                  child: Row(
                    children: [
                      const Image(
                        image: AssetImage("assets/icons/light.png"),
                        width: 30,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      SizedBox(
                        width: 250,
                        child: Wrap(
                          children: [
                            Text(
                              "This will help us calculate your metabolic rate and adapt to the plan.",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 13,
                                  color: Colors.grey.shade700),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 100,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      gender = 'Male';
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 70,
                          backgroundColor: primaryColor,
                          child: Image(image: AssetImage("assets/images/man.png"),height: 100),
                        ),
                        // Container(
                        //   height: 150,
                        //   decoration: const BoxDecoration(
                        //     shape: BoxShape.circle,
                        //     color: Colors.white,
                        //   ),
                        //   child: Image(
                        //     image: AssetImage("assets/icons/man.png",),
                        //   ),
                        // ),
                        const Text(
                          "Male",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      gender = 'Female';
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 70,
                          backgroundColor: primaryColor,
                          child: Image(image: AssetImage("assets/images/female.png"), height: 110,),
                        ),
                        // Container(
                        //   height: 150,
                        //   decoration: const BoxDecoration(
                        //     shape: BoxShape.circle,
                        //     color: Colors.white,
                        //   ),
                        //   child: const Image(
                        //     image: AssetImage("assets/icons/female.png"),
                        //   ),
                        // ),
                        const Text(
                          "Female",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 40,
              ),
              TextButton(
                onPressed: () {
                  gender = 'Prefer not to Say';
                },
                child: const Text(
                  "Prefer Not to Say",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
              ),
              const SizedBox(
                height: 60,
              ),
              Fields.customButton("Continue", () { 
                Navigator.push(context, MaterialPageRoute(builder: (context) => GoalPage(gender: gender,)));
              })
            ],
          ),
        ),
      ),
    );
  }
}
