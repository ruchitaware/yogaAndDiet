import 'package:flutter/material.dart';
import 'package:yoga_and_diet/utils/global_variables.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notifications"),),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        scrollDirection: Axis.horizontal,
        itemCount: notify.length,
        itemBuilder: (context, index) {
          notify[index]? "Empty" : notify[index];
        },
        separatorBuilder: (context, index) => const SizedBox(width: 20),
      ),
    );
  }
}
