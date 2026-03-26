class Category {
  final int cateId;
  final String cateName;
  final String cateDescription;

  Category({
    required this.cateId,
    required this.cateName,
    required this.cateDescription,
  });
}
final List<Category> categories = [
  Category(
    cateId: 1,
    cateName: "Sci-Fi",
    cateDescription: "Science fiction movies",
  ),
  Category(
    cateId: 2,
    cateName: "Action",
    cateDescription: "High energy action movies",
  ),
  Category(
    cateId: 3,
    cateName: "Comedy",
    cateDescription: "Comedy and humor movies",
  ),
];