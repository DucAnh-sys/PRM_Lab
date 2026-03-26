import 'package:flutter/material.dart';
import 'package:lab_prm/screen/homeScreen.dart';
void main() {
  runApp( homeScreen());
}
class homeScreen extends StatelessWidget{
  homeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(home: LocationData());
  }
}