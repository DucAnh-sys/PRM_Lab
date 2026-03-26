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
  static List<Location> locations()
  {
    return [
      Location(id: "01", name: "Nui Phu Si", address: "Nhật Bản", description: "Núi Phú Sĩ sừng sững giữa trời Nhật Bản, với đỉnh núi phủ tuyết trắng tinh khôi như một chiếc mũ mềm mại. Dáng núi hình nón cân đối, uy nghi mà bình yên, soi bóng xuống mặt hồ trong veo tạo nên khung cảnh vừa hùng vĩ vừa thơ mộng. Đây không chỉ là một ngọn núi, mà còn là biểu tượng đẹp đẽ của thiên nhiên và văn hoá Nhật Bản.", countStar: 123, imageUrl : "assets/image/picture.jpg", isFavorite: false),
      Location(id: "01", name: "Nui Phu Si", address: "Nhật Bản", description: "Địa điểm đẹp nhất", countStar: 123, imageUrl : "assets/image/picture.jpg", isFavorite: false),
      Location(id: "01", name: "Nui Phu Si", address: "Nhật Bản", description: "Địa điểm đẹp nhất", countStar: 123, imageUrl : "assets/image/picture.jpg", isFavorite: false),
      Location(id: "01", name: "Nui Phu Si", address: "Nhật Bản", description: "Địa điểm đẹp nhất", countStar: 123, imageUrl : "assets/image/picture.jpg", isFavorite: false)
    ];
  }

}