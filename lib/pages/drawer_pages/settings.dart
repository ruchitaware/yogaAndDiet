import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:settings_ui/settings_ui.dart';

/// Set to `true` to see the full possibilities of the iOS Developer Screen
// const bool runCupertinoApp = false;

// void main() {
//   runApp(
//     DevicePreview(
//       enabled: false,
//       builder: (_) => MyApp(),
//     ),
//   );
// }

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isIntit = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      body: SettingsList(
        sections: [
          SettingsSection(
            // titlePadding: EdgeInsets.all(20),
            title: Text('Section 1'),
            tiles: [
              SettingsTile(
                title: Text('Language'),
                // subtitle: 'English',
                leading: Icon(Icons.language),
                onPressed: (BuildContext context) {},
              ),
              SettingsTile.switchTile(
                title: Text('Use System Theme'),
                leading: Icon(Icons.phone_android),
                onToggle: (value) {
                  setState(() {
                    isIntit = value;
                  });
                },
                initialValue: isIntit,
              ),
            ],
          ),
          SettingsSection(
            title: Text('Section 2'),
            tiles: [
              SettingsTile(
                title: Text('Security'),
                leading: Icon(Icons.lock),
                onPressed: (BuildContext context) {},
              ),
              SettingsTile.switchTile(
                title: Text('Use fingerprint'),
                leading: Icon(Icons.fingerprint),
                onToggle: (value) {
                  // setState(() {
                  //   isIntit = value;
                  // });
                },
                initialValue: true,
              ),
            ],
          ),
        ],
      ),
    );
    // if (runCupertinoApp) {
    //   return CupertinoApp(
    //     locale: DevicePreview.locale(context),
    //     debugShowCheckedModeBanner: false,
    //     localizationsDelegates: <LocalizationsDelegate<dynamic>>[
    //       DefaultMaterialLocalizations.delegate,
    //       DefaultWidgetsLocalizations.delegate,
    //       DefaultCupertinoLocalizations.delegate,
    //     ],
    //     title: 'Settings UI Demo',
    //     home: GalleryScreen(),
    //   );
    // } else {
    //   return MaterialApp(
    //     debugShowCheckedModeBanner: false,
    //     locale: DevicePreview.locale(context),
    //     theme: ThemeData.light(),
    //     darkTheme: ThemeData.dark().copyWith(
    //         cupertinoOverrideTheme: CupertinoThemeData(
    //             barBackgroundColor: Color(0xFF1b1b1b),
    //             brightness: Brightness.dark,
    //             textTheme: CupertinoTextThemeData(primaryColor: Colors.white)),
    //         brightness: Brightness.dark),
    //     title: 'Settings UI Demo',
    //     home: GalleryScreen(),
    //   );
  }
}
