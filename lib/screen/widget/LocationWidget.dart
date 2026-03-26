import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab_prm/entity/Location.dart';

import 'Container.dart';
class LocationImage extends StatelessWidget
{
  Location? location;
  LocationImage({required this.location});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      child: Image.asset(location!.imageUrl, fit: BoxFit.fill),
    );
  }
}
class LocationInfo extends StatefulWidget
{
  Location location;
  LocationInfo({required this.location});
  @override
  State<StatefulWidget> createState() => LocationInfoState(location: location);
}

class LocationInfoState extends State<LocationInfo> {
  Location location;

  LocationInfoState({required this.location});

  void changeState() {
    setState(() {
      location.isFavorite = !location.isFavorite;
      location.countStar += location.isFavorite ? 1 : -1;
    });
    }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
      Expanded(
        flex:6,
        child: Column(
            children: [
              Text(location.name),
              Text(location.address)
            ]
        ),
      ),
      Expanded(
        flex:1,
          child: IconButton(onPressed: changeState, icon: Icon(Icons.star), color: location.isFavorite? Colors.red : Colors.grey,)),
      Expanded(
          flex:1,
          child: Text(location.countStar.toString())),
          Expanded(
              flex:3,
          child: TextButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => Locationdetailpage(location: location)));}, child: Text("ViewDetail"),))
    ]
    );
  }
}

class LocationDescription extends StatelessWidget
{
  Location location;
  LocationDescription({required this.location});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      child: Text(location.description, textAlign: TextAlign.justify,overflow:  TextOverflow.clip),
    );
  }
}

class LocationIcon extends  StatelessWidget
{
  IconData icon;
  String content;
  LocationIcon ({required this.icon, required this.content});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon),
        Text(content)
      ],
    );
  }
}

class LocationContact extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        LocationIcon(icon: Icons.call, content: "CALL"),
        LocationIcon(icon: Icons.near_me, content: "ROUTE"),
        LocationIcon(icon: Icons.share, content: "SHARE"),
      ]
    );
  }
}

class LocationInformation extends StatelessWidget
{
  Location location;
  LocationInformation({required this.location});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      height: 400,
      child: Column(
        children: [
          Expanded(flex: 3, child: LocationImage(location: location)),
          Expanded(flex: 1, child: LocationInfo(location: location)),
          Expanded(flex: 1, child: LocationContact()),
          Expanded(flex: 3, child: LocationDescription(location: location)),
        ],
      ),
    );
  }
}