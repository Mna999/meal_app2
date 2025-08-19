import 'package:flutter/material.dart';
import 'package:meal_app/screens/home_screen.dart';
import 'package:meal_app/screens/theme_manager.dart';
import 'package:meal_app/classes/user.dart';

ThemeManager themeManager = ThemeManager();
void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    themeManager.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 24, 64, 97),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: themeManager.themeMode,
      debugShowCheckedModeBanner: false,
      title: 'MacroBuddy',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: Color(0xFF64B5F6), brightness: Brightness.light),
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}