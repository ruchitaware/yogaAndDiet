import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:yoga_and_diet/pages/drawer_pages/notifications.dart';
import 'package:yoga_and_diet/pages/profile_pages/profile_page.dart';
import 'package:yoga_and_diet/signing_pages/login_in_email.dart';
import 'package:yoga_and_diet/utils/global_variables.dart';
import 'package:yoga_and_diet/widgets/custom_drawer.dart';
import 'package:yoga_and_diet/widgets/custom_fields.dart';

class NavBar extends StatefulWidget {
  const NavBar({
    super.key,
  });

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  
  void getInitialMessage() async {
    RemoteMessage? message =
        await FirebaseMessaging.instance.getInitialMessage();

    if (message != null) {
      if (message.data["page"] == "phone") {
        log("Notification received through on background message closed app !");
        notify.add(ListTile(
          title: Text(message.notification!.title== null ? " " : "${message.notification!.title!} "),
          subtitle: message.data["text"],
        ));

        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => ProfilePage()));
      }
    }
  }

  @override
  void initState() {
    super.initState();
    pageController = PageController();

    getInitialMessage();

    FirebaseMessaging.onMessage.listen((message) {
      Fields.customAlertBox(context, "${message.notification!.title}");

      log("Notification received through on message!");
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      Fields.customAlertBox(context, "${message.notification!.title}");

      log("Notification received through on message opened app!");
    });
  }

  int _page = 0;
  late PageController pageController;

  @override
  void dispose() {
    super.dispose();
    pageController.dispose();
  }

  void navigationTaped(int page) {
    pageController.jumpToPage(page);
  }

  String? selectedEvent;

  void onPageChanged(int page) {
    setState(() {
      _page = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Colors.blue,
        elevation: 0,
        title: Text(_page == 0
            ? "Home"
            : _page == 1
                ? 'Yoga'
                : _page == 2
                    ? "Diet"
                    : _page == 3
                        ? "Progress"
                        : "Profile"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => NotificationsPage()));
            },
            icon: const Icon(Icons.notifications_outlined),
          ),
          IconButton(
            onPressed: () async {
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
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      drawer: CustomDrawer(),
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: pageController,
        onPageChanged: onPageChanged,
        children: bottomNavigationBarItem,
      ),
      bottomNavigationBar: CupertinoTabBar(
        // backgroundColor: darkBgColor,
        height: 60,
        border: const Border.symmetric(
          horizontal: BorderSide.none,
          vertical: BorderSide.none,
        ),
        currentIndex: _page,
        // iconSize: 30,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home_outlined,
              // color: _page == 0 ? greenColor : whiteColor,
            ),
            activeIcon: Icon(Icons.home_filled),
            label: "Home",
            //backgroundColor: Theme.of(context).colorScheme.primary,
          ),
          BottomNavigationBarItem(
              icon: Icon(
                Icons.video_library_outlined,
                // color: _page == 1 ? greenColor : whiteColor,
              ),
              activeIcon: Icon(Icons.video_library),
              label: "Yoga"
              //backgroundColor: Theme.of(context).colorScheme.primary,
              ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.restaurant_menu,
              // color: _page == 2 ? greenColor : whiteColor,
              // size: 40,
            ),
            activeIcon: Icon(Icons.restaurant_menu),
            label: "Diet",
            //backgroundColor: Theme.of(context).colorScheme.primary,
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.local_activity_outlined,
              // color: _page == 3 ? greenColor : whiteColor,
              // size: 40,
            ),
            activeIcon: Icon(Icons.local_activity),
            label: "Progress",
            //backgroundColor: Theme.of(context).colorScheme.primary,
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person_outline,
              // color: _page == 4 ? greenColor : whiteColor,
              // size: 40,
            ),
            activeIcon: Icon(Icons.person),
            label: "Profile",
            //backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        ],
        onTap: navigationTaped,
      ),
    );
  }
}
