import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab4_prm/model/exe3Model.dart';
class Exe3 extends StatelessWidget{
 List<exe3> listMovie = exe3.list;
 Exe3({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: Text("Exercise 3 - Layout Demo")),
      body: Column(children: [
        Text("Now Playing", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Expanded(
          child: ListView.builder(
            itemCount : listMovie.length,
            itemBuilder: (context, index) => Movie(movie: listMovie[index]),
          ),
        ),
      ],)
    );

  }
}

class Movie extends StatelessWidget{
  exe3 movie;
  Movie({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding:  const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
          children: [
        Expanded(flex: 1,child: CircleAvatar(child: Text(movie.name[0].toUpperCase()))),
        Expanded(flex: 6,
          child: Padding(
            padding: const EdgeInsets.only( left:10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text(movie.name, style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),
              Text(movie.description),
            ],
            ),
          ),
        )
      ]
      ),
    );
  }
}

