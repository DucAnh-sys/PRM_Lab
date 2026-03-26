import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../entity/Location.dart';
import 'LocationWidget.dart';

class Locationdetailpage extends StatelessWidget {
  final Location location;
  Locationdetailpage({required this.location});
  List<Location> locations = Location.locations();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        appBar: AppBar(
          title: Text("Flutter layout demo"),
        ),
        body: LocationInformation(location: location)
    );
  }
}