import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart';

import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const ClassPulseApp());
}

class ClassPulseApp extends StatefulWidget {
  const ClassPulseApp({super.key});

  @override
  State<ClassPulseApp> createState() => _ClassPulseAppState();
}

class _ClassPulseAppState extends State<ClassPulseApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light
              ? ThemeMode.dark
              : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ClassPulse',

      themeMode: _themeMode,

      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.indigo,
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
      ),

      home:
          FirebaseAuth.instance.currentUser != null
              ? HomeScreen(
                  toggleTheme: toggleTheme,
                  isDarkMode: _themeMode == ThemeMode.dark,
                )
              : LoginScreen(
                  toggleTheme: toggleTheme,
                  isDarkMode: _themeMode == ThemeMode.dark,
                ),
    );
  }
}