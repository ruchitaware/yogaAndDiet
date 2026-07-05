import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_share/flutter_share.dart';
import 'package:rate_my_app/rate_my_app.dart';
import 'package:yoga_and_diet/pages/drawer_pages/notifications.dart';
import 'package:yoga_and_diet/pages/drawer_pages/settings.dart';
import 'package:yoga_and_diet/pages/profile_pages/profile_page.dart';
import 'package:yoga_and_diet/signing_pages/login_in_email.dart';
import 'package:yoga_and_diet/utils/colors.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  String myEmail = '';
  String profilePic = '';
  String myUsername = '';
  bool isLoading = true;

  RateMyApp _rateMyApp = RateMyApp (
    preferencesPrefix: 'rateMyApp_pro',
    minDays: 3,
    minLaunches: 7,
    remindDays: 2,
    remindLaunches: 5
);

  @override
  void initState() {
    super.initState();
    _getdata();
  }

  void _getdata() async {
    final user = _firebaseAuth.currentUser;
    try {
      FirebaseFirestore.instance
          .collection('Users')
          .doc(user!.uid)
          .snapshots()
          .listen((userData) {
        if (userData.exists) {
          setState(() {
            myUsername = userData.data()!['name'] ?? '';
            myEmail = userData.data()!['email'] ?? '';
            profilePic = userData.data()!['profile_pic'];
            isLoading = false;
          });
        } else {
          setState(() {
            isLoading = true;
          });
        }
      });
    } on FirebaseException catch (ex) {
      log(ex.code.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: isLoading == true
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView(
              padding: const EdgeInsets.all(0),
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [
                    primaryColor,
                    primaryColor3,
                    primaryColor.withOpacity(0.7),
                    const Color(0xffe8f7fd),
                  ], begin: Alignment.bottomLeft, end: Alignment.topRight)),
                  child: UserAccountsDrawerHeader(
                    decoration: const BoxDecoration(color: Colors.transparent),
                    accountName: Text(
                      myUsername,
                      style: const TextStyle(fontSize: 18),
                    ),
                    accountEmail: Text(myEmail),
                    currentAccountPictureSize: const Size.square(50),
                    currentAccountPicture: CircleAvatar(
                      backgroundColor: Colors.grey[300],
                      backgroundImage: NetworkImage(profilePic),
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(
                    Icons.person,
                    color: Theme.of(context).primaryColor,
                  ),
                  title: const Text(
                    ' My Profile ',
                    style: TextStyle(fontSize: 17),
                  ),
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ProfilePage()));
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.favorite,
                    color: Theme.of(context).primaryColor,
                  ),
                  title: const Text(
                    'My Favorites',
                    style: TextStyle(fontSize: 17),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.notifications,
                    color: Theme.of(context).primaryColor,
                  ),
                  title: const Text(
                    ' Notifications ',
                    style: TextStyle(fontSize: 17),
                  ),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationsPage()));
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.settings,
                    color: Theme.of(context).primaryColor,
                  ),
                  title: const Text(
                    ' Settings ',
                    style: TextStyle(fontSize: 17),
                  ),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsPage()));
                    // Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.share,
                    color: Theme.of(context).primaryColor,
                  ),
                  title: const Text(
                    'Share',
                    style: TextStyle(fontSize: 17),
                  ),
                  onTap: () async {
                    final String appLink =
                        'https://play.google.com/store/apps/details?id=com.example.myapp';
                    final String message = 'Check out my new app: $appLink';

                    // Share the app link and message using the share dialog
                    await FlutterShare.share(
                        title: 'Share App', text: message, linkUrl: appLink);
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.star,
                    color: Theme.of(context).primaryColor,
                  ),
                  title: const Text(
                    ' Rate Us!',
                    style: TextStyle(fontSize: 17),
                  ),
                  onTap: () {
                    showDialog(context: context, builder: (context) => 
                    AlertDialog(
                      title: Text("Rate Us"),
                      content: Container(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.star,),
                            Icon(Icons.star,),
                            Icon(Icons.star,),
                            Icon(Icons.star,),
                            Icon(Icons.star,),
                          ],
                        ),
                      ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            actions: [
              TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("OK"))
            ],
                    ));
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.logout,
                    color: Theme.of(context).primaryColor,
                  ),
                  title: const Text(
                    'LogOut',
                    style: TextStyle(fontSize: 17),
                  ),
                  onTap: () async {
                    try {
                      FirebaseAuth.instance.signOut().then((value) =>
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => LoginWithEmail())));
                    } on FirebaseException catch (ex) {
                      log(ex.code.toString());
                    }
                  },
                ),
              ],
            ),
    );
  }
}
