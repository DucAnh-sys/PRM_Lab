import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'exe1.dart';
import 'exe2.dart';
import 'exe3.dart';
import 'exe4.dart';
import 'exe5.dart';


class Home extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  const Home({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lab4 - Flutter UI Fundamentals")),
      body: ListView(
        children: [
          Exercise(name: "Exercise 1", description: "Core Widgets Demo", screen: const Exe1()),
          Exercise(name: "Exercise 2", description: "Input Controls Demo", screen: const Exe2()),
          Exercise(name: "Exercise 3", description: "Layout Demo", screen: Exe3()),
          Exercise(
            name: "Exercise 4",
            description: "App Structure & Theme",
            screen: Exe4(
              isDark: isDark,
              onThemeChanged: onThemeChanged,
            ),
          ),
          Exercise(name: "Exercise 5", description: "Common UI Fixes", screen: Exe5()),
        ],
      ),
    );
  }
}

class Exercise extends StatelessWidget{
  String name;
  String description;
  final Widget screen;
  Exercise({required this.name, required this.description,  required this.screen});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder:(_)=> screen),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Expanded(flex: 5, child: Text("$name  -  $description")),
            Expanded(flex: 1, child: Icon(Icons.arrow_right)),
          ],
        ),
      ),
    );
  }
}