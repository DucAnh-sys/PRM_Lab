import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab_prm/entity/Location.dart';

class ImageContainer extends StatelessWidget {
  Location location;
  ImageContainer({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Image.asset(
        location.imageUrl,
        fit: BoxFit.cover,
      ),
    );
  }
}

class LocationData extends StatelessWidget{

  final Location location = Location(
      id: "01",
      name: "Nui Phu Si",
      address: "Nhật Bản",
      description: "Địa điểm đẹp nhất",
      countStar: 123,
      imageUrl : "assets/image/picture.jpg",
      isFavorite: false);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter layout demo"),

      ),
      body: Column(
        children: [
          Expanded(child: ImageContainer(location: location)),
          LocationInfo(location: location)
        ],
      ),
  //   bottomNavigationBar: ,
    );
  }
}


class LocationInfo extends StatefulWidget {
  Location location;

  LocationInfo({super.key, required this.location});
  @override
  State<LocationInfo> createState() => LocationInfoState(location: location);
}

class LocationInfoState extends State<LocationInfo>{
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
    return Container(
      padding: const EdgeInsets.all(30),
        child: Card(
          child: Column(
            children: [
              Row(
                children: [
                  Row(
                    children: [
                      Column(children: [
                        Text(location.name, style: TextStyle(fontSize: 20)),
                        Text(location.address, style: TextStyle(fontSize: 15))
                      ],)
                    ]
                  ),
                  Row(
                    children: [IconButton(onPressed: changeState, icon: Icon(Icons.star, color: location.isFavorite ? Colors.red : Colors.grey)),
                      Text(location.countStar.toString())],
                  ),
                ],
              ),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [

                      Icon(Icons.call, color: Colors.blue),
                      Icon(Icons.route, color: Colors.blue),
                    ],
                  ),
                ],
              ),

              Column(
                children: [
                  Text(location.description, style: TextStyle(fontSize: 15))
                ],
              )
            ],
          )
        )
    );
  }
}

