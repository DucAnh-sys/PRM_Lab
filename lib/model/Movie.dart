class Movie {
  final int id;
  final String name;
  final String description;
  final String imageUrl;
  final int cateId;
  final int year;
  final double rating;

  Movie({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.cateId,
    required this.rating,
    required this.year,
  });
}
final List<Movie> movies = [
  Movie(
    id: 1,
    name: "Dune: Part Two",
    description: "Paul Atreides unites with Chani and the Fremen while seeking revenge against the conspirators who destroyed his family.",
    imageUrl:
    "assets/image/spiderman.jpg",
    cateId: 1,
    year: 2023,
    rating: 8.6,
  ),
  Movie(
    id: 2,
    name: "Deadpool & Wolverine",
    description: "The multiverse gets messy when Wade Wilson teams up with Wolverine for a not-so-family-friendly mission.",
    imageUrl:
    "assets/image/meo.jpg",
    cateId: 2,
    year: 2023,
    rating: 8.3,
  ),
];