class ProductsData {
  int? id;
  String? title;
  double? price;
  String? description;
  String? category;
  String? image;
  Rating? rating;

  ProductsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    price = json['price']?.toDouble();
    description = json['description'];
    category = json['category'];
    image = json['thumbnail']??'';
    rating = json['rating'] != null ? Rating(rate: json['rating']?.toDouble()) : null;
  }
}

class Rating {
  double? rate;

  Rating({this.rate});
}
