import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:yoga_and_diet/firebase_options.dart';
import 'package:yoga_and_diet/pages/notifications/notifications_service.dart';
import 'package:yoga_and_diet/splash_screens/main_splash_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await NotificationService.initialize();

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yoga And Diet',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: false,
      ),
      home:  const SplashScreen(),
    );
  }
}


// MultiProvider(
      
//       providers: [
//                 ChangeNotifierProvider(create: (_) => CategoriesProvider(),)

//       ],
//       child: MaterialApp(
//         title: 'Yoga And Diet',
//         debugShowCheckedModeBanner: false,
//         theme: ThemeData(
//           colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
//           // primarySwatch: Colors.blue,
//           useMaterial3: false,
//         ),
//         home:  const FirstSplashScreen(),
//         routes: {
//           '/home':(context) => const HomePage(),
//           "/splashScreen":(context) => const FirstSplashScreen(),
//           '/signup' :(context) => const SignUpPage()
//         },
//       ),
//     );