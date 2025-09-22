import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_notes/firebase_options.dart';
import 'package:firebase_notes/ui_page/home_page.dart';
import 'package:firebase_notes/ui_page/login_page/ligin_page.dart';
import 'package:firebase_notes/ui_page/sing_up/singup_page.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginPage(),

    );
  }
}

