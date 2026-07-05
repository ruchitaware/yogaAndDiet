import 'package:flutter/material.dart';
import 'package:yoga_and_diet/services/localdb.dart';
import 'package:yoga_and_diet/utils/colors.dart';

class DashBoard extends StatefulWidget {
  const DashBoard({super.key});

  @override
  State<DashBoard> createState() => _DashBoardState();
}

class _DashBoardState extends State<DashBoard> {
  int? streak;
  int? kcal;
  int? womin;
  void GetFitnessData() async {
    streak = await LocalDB.getStreak();
    kcal = await LocalDB.getKcal();
    womin = await LocalDB.getWorkOutTime();

    print(await LocalDB.getLastDoneOn());
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          //  SliverAppBar(
          //   expandedHeight: 200,
          //   pinned: true,
          //   toolbarHeight: 60,
          //   backgroundColor: primaryColor,
          //   title: Text("DashBoard"),
          //   flexibleSpace: FlexibleSpaceBar(
          //     collapseMode: CollapseMode.parallax,
          //     background: Image.asset(
          //       "assets/images/meditation_boy.png",
          //       alignment: Alignment.bottomRight,
          //     ),
          //   ),
          // ),
          SliverToBoxAdapter(
            child: Container(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  children: [
                    Image(image: const AssetImage("assets/images/meditation_boy.png"), height: 200,),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(25)),
                        boxShadow: [
                          BoxShadow(
                              blurRadius: 2,
                              color: Colors.black.withAlpha(50),
                              offset: Offset(3, 3))
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        // crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 20.0),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image(
                                    image: AssetImage(
                                        "assets/icons/streak.png"),
                                    width: 40,
                                  ),
                                  Text(
                                    streak.toString() == "null"
                                        ? "0"
                                        : streak.toString(),
                                    style: const TextStyle(
                                        color: Colors.black, fontSize: 23),
                                  ),
                                  const Text("Streak",
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 13))
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 20.0),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image(
                                    image: AssetImage(
                                        "assets/icons/trophy_icon.png"),
                                    width: 40,
                                  ),
                                  Text("01"),
                                  Text("Level")
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 20.0),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image(
                                    image: AssetImage(
                                        "assets/icons/trophy_icon.png"),
                                    width: 40,
                                  ),
                                  Text("01"),
                                  Text("Level")
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
