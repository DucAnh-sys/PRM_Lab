import 'package:flutter/material.dart';
import 'package:lab4_prm/exe/exe3.dart';
import 'package:lab4_prm/exe/exe2.dart';
import 'package:lab4_prm/exe/homepage.dart';
void main() {
  runApp(const AppRoot());
}

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => AppRootState();
}

class AppRootState extends State<AppRoot> {
  bool isDark = false;

  void toggleTheme(bool value) {
    setState(() {
      isDark = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.light,
        colorSchemeSeed: Colors.deepPurple,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.deepPurple,
      ),

      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

      home: Home(
        isDark: isDark,
        onThemeChanged: toggleTheme,
      ),
    );
  }
}
