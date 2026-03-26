import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab_prm/entity/Location.dart';
import 'package:lab_prm/screen/widget/LocationWidget.dart';
class Locationlistpage extends StatelessWidget {
  List<Location> locations = Location.locations();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        appBar: AppBar(
          title: Text("Flutter layout demo"),
        ),
        body: ListView( children: [
          for (int i = 0; i < locations.length; i++)
           LocationInformation(location: locations[i])
        ])
    );
  }
}