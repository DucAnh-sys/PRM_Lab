class Location {
  final String id;
  final String name;
  final String address;
  final String description;
  int countStar;
  final String imageUrl;
  bool isFavorite;

  void set IsFavorite(bool value){
    isFavorite = value;
  }

  void set CountStar(int value){
    countStar = countStar + value;
  }
  Location({
    required this.id,
    required this.name,
    this.address = "",
    this.description = "",
    this.countStar = 0,
    this.imageUrl = "",
    this.isFavorite = false,
});

}