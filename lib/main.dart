import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:notesapp/Screens/Homescreen.dart';
import 'package:notesapp/Screens/addscreen.dart';
import 'package:notesapp/Screens/diarypage.dart';
import 'package:notesapp/Screens/history.dart';
import 'package:notesapp/Screens/home.dart';
import 'package:notesapp/Screens/login.dart';
import 'package:notesapp/Screens/signup.dart';
import 'package:notesapp/Screens/splashscreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences pref = await SharedPreferences.getInstance();
  bool? isloggedin = pref.getBool('islog') ?? false;
  
   if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
         apiKey: "AIzaSyA_0jqUMaDZgFygoxqT2R0uT8Exb_0K8P4",
  authDomain: "notesapp-3b064.firebaseapp.com",
  projectId: "notesapp-3b064",
  storageBucket: "notesapp-3b064.firebasestorage.app",
  messagingSenderId: "588067283845",
  appId: "1:588067283845:web:95476643100a48cc3a5aec",
  measurementId: "G-125NLXXP46"
      ),
    );
  } else {
    await Firebase.initializeApp();
  }
   runApp(MainApp(isloggedin: isloggedin));
}

class MainApp extends StatelessWidget {
  final bool isloggedin;
   const MainApp({super.key, required this.isloggedin});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //initialRoute: '/login',
      routes: {
        '/login': (context) => Login(),
        '/signup': (context) => Signup(),
        '/home':(context)=>Home(),
        '/history':(context)=>History(),
        '/homescreen':(context)=>Homescreen(),
        '/addscreen':(context)=>Addscreen(),
        '/diarypage':(context)=>Diarypage(),
      },
      home: SplashPage(),
    );
  }
}
