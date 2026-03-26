import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Exe1 extends StatelessWidget{
  const Exe1({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome to Flutter UI")
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Icon(
            Icons.movie_creation,
            size: 120,
            color: Colors.blue,
          ),
          const SizedBox(height: 12),
          ImageContainer(),
          Expanded(child: ListCard()),
        ],
      )
    );
  }
}


class ImageContainer extends StatelessWidget{
  const ImageContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset("assets/image/catImage.jpg");
  }
}

class ListCard extends StatelessWidget {
  List<Movie> listCard = [
    Movie(id: 1, name: "Card 1", content: "content1"),
    Movie(id: 2, name: "Card 2", content: "content2"),
    Movie(id: 3, name: "Card 3", content: "content3"),

  ];

  ListCard({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return ListView.builder(
      itemCount: listCard.length,
        itemBuilder: (context, index) => CardView(movie: listCard[index]));
  }
}

class CardView extends StatelessWidget {
  final Movie movie;
  CardView({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: SizedBox(
            height: 80,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.star),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                  Text("MovieItem"),
                  Text("${movie.name}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                  Text("${movie.content}", style: TextStyle(fontSize: 15),)
                ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Movie{
  final int id;
  final String name;
  final String content;

  const Movie({required this.id, required this.name, required this.content});
}

