import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../model/Movie.dart';

class HomePage extends StatefulWidget{

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Movie> searchMovie = movies;

  void searchMovieByName(String query) {
    setState(() {
      if(query.isEmpty) {
        searchMovie = movies;
        return;
      } else {
        searchMovie = movies.where((movie) {
          return movie.name.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: SearchBar(onChanged: searchMovieByName),
      ),
      body: MovieListGridView(movies: searchMovie),

    );
  }
}
class MovieCard extends StatelessWidget{
  final Movie movie;
  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Card(
      child: Padding(
        padding: const EdgeInsets.only(top: 20.0),
        child: Column(
          children: [
            SizedBox(
              width: 350,
              height: 200,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(movie.imageUrl, fit: BoxFit.cover),
              )
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment:CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                Text(movie.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text("Year: " + movie.year.toString(), style: TextStyle(fontSize: 15)),
                Text("Rating: ${movie.rating.toString()}" , style: TextStyle(fontSize: 15))
              ],),
            )
          ],
        ),
      )
    );
  }
}

class MovieListGridView extends StatelessWidget {
  final List<Movie> movies;
  const MovieListGridView({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    int crossAxisCount = MediaQuery.of(context).orientation == Orientation.landscape ? 2 : 1;
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: movies.length,
        gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.2,
    ),
        itemBuilder: (context, index){
          return MovieCard(movie: movies[index]);
        });
  }
}

class SearchBar extends StatelessWidget{
  final ValueChanged<String> onChanged;
  const SearchBar({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
      hintText: 'Search',
      prefixIcon: Icon(Icons.search),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    );
  }

}