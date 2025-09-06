class ProductModel {
  final int id;
  final String description;
  final String title;
  final num price;
  final String category;
  final String image;
  ProductModel(
      {required this.category,
        required this.price,
        required this.description,
        required this.image,
        required this.id, required this.title});
  factory ProductModel.fromJson(Map<String, dynamic> json){
    return ProductModel(title: json["title"],
        category: json["category"],
       price: json["price"],
        description: json["description"],
        image: json["image"],
        id: json["id"]);
  }
}