import 'package:flutter/material.dart';

class PosePage extends StatelessWidget {
  final index, pose;
  const PosePage({super.key, this.index, this.pose});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(children: [
                Container(
          height: 350,
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(pose[index]["url_png"]))),
          
                ),
                SizedBox(height: 10,),
                Text(pose[index]["english_name"], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(pose[index]["pose_description"], style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),),
                ),
              ]),
        ));
  }
}
