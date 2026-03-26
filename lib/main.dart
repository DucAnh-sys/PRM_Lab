import 'package:flutter/material.dart';
import 'package:lab2_prm/Exe/exe1.dart';
import 'package:lab2_prm/Exe/exe2.dart';

import 'Exe/exe3.dart';
import 'Exe/exe4.dart';
import 'Exe/exe5.dart';

void main() {
  Exe1();
  Exe2();
  Exe3();
  Exe4();
  Exe5();
}
class MyApp extends StatelessWidget
{
  MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: SafeArea(
          child: Scaffold(
              appBar: AppBar(
                title: Text("First App"),
                backgroundColor: Colors.blueAccent,
              ),
              body: Text("Hello world")
          )),
    );
  }
}
