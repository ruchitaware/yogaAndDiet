import 'package:flutter/material.dart';
import 'package:flutter_share/flutter_share.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:yoga_and_diet/services/localdb.dart';

class Finish extends StatelessWidget {
  int time;
  Finish({super.key, required this.time});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<UpdateFitnessModel>(
      create: (context) => UpdateFitnessModel(time*6),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.network(
                  "https://media.istockphoto.com/vectors/first-prize-gold-trophy-iconprize-gold-trophy-winner-first-prize-vector-id1183252990?k=20&m=1183252990&s=612x612&w=0&h=BNbDi4XxEy8rYBRhxDl3c_bFyALnUUcsKDEB5EfW2TY=",
                  width: 350,
                  height: 350,
                )
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Text("Congrats !", style: TextStyle(fontSize: 30),),
            Text("You have succesfully finished!", style: TextStyle(fontSize: 20),),
            Text("Keep going on...", style: TextStyle(fontSize: 17),),
            const Spacer(),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 13, horizontal: 50),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text(
                        (time*6).toString(),
                        style: TextStyle(
                            fontSize: 26, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "KCal",
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold),
                      )
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        time.toString(),
                        style: TextStyle(
                            fontSize: 26, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Minutes",
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold),
                      )
                    ],
                  )
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "DO IT AGAIN",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
                  ),
                  TextButton(
                    onPressed: ()async{
                      final String appLink =
                        'https://play.google.com/store/apps/details?id=com.example.myapp';
                    final String message = 'Check out my new app: $appLink';

                    // Share the app link and message using the share dialog
                    await FlutterShare.share(
                        title: 'Share App', text: message, linkUrl: appLink);
                    },
                    child: Text(
                      "SHARE",
                      style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Divider(
              thickness: 2,
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              child: Column(
                children: [
                  ElevatedButton(
                      onPressed: () {},
                      child: Container(
                        width: MediaQuery.of(context).size.width - 70,
                        padding: const EdgeInsets.all(18.0),
                        child: Text(
                          "RATE OUR APP",
                          style: TextStyle(fontSize: 20),
                          textAlign: TextAlign.center,
                        ),
                      ))
                ],
              ),
            ),
            SizedBox(
              height: 50,
            ),
            Consumer<UpdateFitnessModel>(
              builder: (context, myModel, child) {
                return Container();
              },
            )
          ],
        ),
      ),
    );
  }
}

class UpdateFitnessModel with ChangeNotifier {
  UpdateFitnessModel(int cal) {
    print("IT WORKS");
    SetWorkoutTime();
    LastWorkOutDoneOn();
    SetMyKCAL(cal);
  }
  int a = 1;

  void SetWorkoutTime() async {
    print("SetWorkoutTime");
    String? StartTime = await LocalDB.getStartTime();
    DateTime tempDate = new DateFormat("yyyy-MM-dd hh:mm:ss")
        .parse(StartTime ?? "2022-05-24 19:31:15.182");
    int difference = DateTime.now().difference(tempDate).inMinutes;
    int? mywotime = await LocalDB.getWorkOutTime();
    print(mywotime);
// LocalDB.setWorkOutTime( mywotime! + 59);
    LocalDB.setWorkOutTime(mywotime! + difference);
  }

  void LastWorkOutDoneOn() async {
    print("LAST WORKOUT DOEN");

    DateTime tempDate = new DateFormat("yyyy-MM-dd hh:mm:ss")
        .parse(await LocalDB.getLastDoneOn() ?? "2022-05-24 19:31:15.182");
    int difference = DateTime.now().difference(tempDate).inDays;
    if (difference == 0) {
      print("GOOD JOB");
    } else {
      int? streaknow = await LocalDB.getStreak();
      LocalDB.setStreak(streaknow! + 1);
    }

    await LocalDB.setLastDoneOn(DateTime.now().toString());
  }

  void SetMyKCAL(int myKCAL) async {
    print("SetMyKCAL");
    int? kcal = await LocalDB.getKcal();
    print(kcal);
    LocalDB.setkcal(kcal.toString() == "null" ? 0 : kcal! + myKCAL);
  }
//TODO: Set the initial value of straek and lastdone on in starting of app
}
