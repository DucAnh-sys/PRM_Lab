import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab5_prm/entity/Category.dart';
import 'package:lab5_prm/entity/movie.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;
  final Category category;

  const MovieDetailScreen({
    super.key,
    required this.movie,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              movie.imageUrl,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.name,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Text("Category: ${category.cateName}"),
                  const SizedBox(height: 20),
                  Text( movie.description, style: const TextStyle(height: 1.5)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(children: [
                        Icon(Icons.favorite),
                        Text("Favorite")
                      ],),
                      Column(children: [
                        Icon(Icons.star),
                        Text("Rate")
                      ],),
                      Column(children: [
                        Icon(Icons.share),
                        Text("Share")
                      ],)
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text("Trailers", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                  ListTile(
                    leading: const Icon(Icons.play_circle_fill),
                    title: const Text("Official Trailer #1"),
                  ),
                  ListTile(
                    leading: const Icon(Icons.play_circle_fill),
                    title: const Text("Behind the Scenes"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}