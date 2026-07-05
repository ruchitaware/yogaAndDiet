import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/break.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/finish.dart';
import 'package:yoga_and_diet/services/localdb.dart';

class WorkOutDet extends StatelessWidget {
  List<dynamic> ListOfYoga;
  int time;
  int yogaindex;

  WorkOutDet({
    super.key,
    required this.time,
    required this.ListOfYoga,
    required this.yogaindex,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TimerModelSec>(
      create: (context) => TimerModelSec(context, ListOfYoga, yogaindex + 1, time),
      child: Consumer<TimerModelSec>(builder: (context, myModel, child) {
        return WillPopScope(
          onWillPop: () async {
            myModel.show();
            return false;
          },
          child: Scaffold(
            body: Stack(
              children: [
                Column(
                  children: [
                    Container(
                      height: 350,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              fit: BoxFit.cover,
                              image: NetworkImage(
                                  ListOfYoga[yogaindex]['url_png']))),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Text(
                        ListOfYoga[yogaindex]["english_name"],
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 20),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const Spacer(),
                    Container(
                        margin: const EdgeInsets.symmetric(horizontal: 80),
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 25),
                        decoration: BoxDecoration(
                            color: Colors.blueAccent,
                            borderRadius: BorderRadius.circular(50)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "00",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 30,
                                  color: Colors.white),
                            ),
                            const Text(
                              " : ",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 30,
                                  color: Colors.white),
                            ),
                            Consumer<TimerModelSec>(
                              builder: (context, myModel, child) {
                                return Text(
                                  myModel.countdown.toString().length == 1
                                      ? "0${myModel.countdown}"
                                      : myModel.countdown.toString(),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 30,
                                      color: Colors.white),
                                );
                              },
                            )
                          ],
                        )),
                    const Spacer(),
                    const SizedBox(
                      height: 30,
                    ),
                    Consumer<TimerModelSec>(
                      builder: (context, myModel, child) {
                        return ElevatedButton(
                            onPressed: () {
                              myModel.show();
                            },
                            child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 15),
                                child: const Text(
                                  "Pause",
                                  style: TextStyle(fontSize: 20),
                                )));
                      },
                    ),
                    const Spacer(),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          yogaindex != 0
                              ? Consumer<TimerModelSec>(
                                  builder: (context, myModel, child) {
                                  return TextButton(
                                      onPressed: () async {
                                        myModel.Pass();
                                        await Future.delayed(
                                            const Duration(seconds: 1));
                                        Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => BreakTime(
                                                    ListOfYoga: ListOfYoga,
                                                    yogaindex: yogaindex - 1,
                                                    time: time,)));
                                        // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>WorkOutDet(ListOfYoga: ListOfYoga, yogaindex: yogaindex-1)));
                                      },
                                      child: const Text(
                                        "Previous",
                                        style: TextStyle(fontSize: 16),
                                      ));
                                })
                              : Container(),
                          yogaindex != ListOfYoga.length - 1
                              ? Consumer<TimerModelSec>(
                                  builder: (context, myModel, child) {
                                  return TextButton(
                                      onPressed: () async {
                                        myModel.Pass();
                                        await Future.delayed(
                                            const Duration(seconds: 1));
                                        Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => BreakTime(
                                                    ListOfYoga: ListOfYoga,
                                                    yogaindex: yogaindex + 1, time: time,)));
                                        // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>WorkOutDet(ListOfYoga: ListOfYoga, yogaindex: yogaindex+1)));
                                      },
                                      child: const Text(
                                        "Next",
                                        style: TextStyle(fontSize: 16),
                                      ));
                                })
                              : Container()
                        ],
                      ),
                    ),
                    Divider(
                      thickness: 2,
                    ),
                    Align(
                        alignment: Alignment.bottomLeft,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 15),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "Next: ${yogaindex >= ListOfYoga.length - 1 ? "Finish" : ListOfYoga[yogaindex + 1]["english_name"]}",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ))
                  ],
                ),
                Consumer<TimerModelSec>(
                  builder: (context, myModel, child) {
                    return Visibility(
                        visible: myModel.visible,
                        child: Container(
                          color: Colors.blueAccent.withOpacity(0.9),
                          height: MediaQuery.of(context).size.height,
                          width: MediaQuery.of(context).size.width,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Pause",
                                style: TextStyle(
                                    fontSize: 40,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              const Text(
                                "Yoga feels better",
                                style: TextStyle(
                                    fontSize: 13, color: Colors.white),
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                              OutlinedButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => WorkOutDet(
                                                ListOfYoga: ListOfYoga,
                                                yogaindex: 0,
                                                time: time,
                                              )));
                                },
                                child: const SizedBox(
                                  width: 180,
                                  child: Text(
                                    "Restart",
                                    style: TextStyle(color: Colors.white),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              OutlinedButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    width: 180,
                                    child: Text(
                                      "Quit",
                                      style: TextStyle(color: Colors.white),
                                      textAlign: TextAlign.center,
                                    ),
                                  )),
                              OutlinedButton(
                                onPressed: () {
                                  myModel.hide();
                                },
                                child: Container(
                                  width: 180,
                                  child: const Text(
                                    "Resume",
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.all(
                                        Colors.white)),
                              )
                            ],
                          ),
                        ));
                  },
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}

class TimerModelSec with ChangeNotifier {
  TimerModelSec(context, List<dynamic> ListOfYoga, int yogaindex, int time) {
    setCDownValue(countdown, true);
    CheckIfLast(yogaindex >= ListOfYoga.length - 1);
    MyTimerSec(context, ListOfYoga, yogaindex, time);
    ReadTime(yogaindex);
  }
  int countdown = 30;
  bool isLast = false;

  void ReadTime(int yogaindex) {
    print(yogaindex);
    if (yogaindex == 1) {
      String now = DateTime.now().toString();
      LocalDB.setStartTime(now);
    }
  }

  void CheckIfLast(bool Ans) {
    isLast = Ans;
  }

  void setCDownValue(int count, bool isSec) {
    countdown = isSec ? count : 10000;
  }

  bool visible = false;
  bool isPassed = false;

  MyTimerSec(context, List<dynamic> ListOfYoga, int yogaindex, int time) async {
    Timer.periodic(Duration(seconds: 1), (timer) async {
      visible ? countdown + 0 : countdown--;
      notifyListeners();
      if (countdown == 0) {
        timer.cancel();
        isLast
            ? Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => Finish(time: time,)))
            : Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => BreakTime(
                        ListOfYoga: ListOfYoga, yogaindex: yogaindex, time: time,)));
      } else if (isPassed) {
        timer.cancel();
      }
    });
  }

  void show() {
    visible = true;
    notifyListeners();
  }

  void Pass() {
    isPassed = true;
    notifyListeners();
  }

  void hide() {
    visible = false;
    notifyListeners();
  }
}
