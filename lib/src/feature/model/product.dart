class ProductModel {
  String? name;
  String? description;
  double? price;

  ProductModel({this.name, this.description, this.price});

  ProductModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    description = json['description'];
    price = json['price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['description'] = this.description;
    data['price'] = this.price?.toDouble() ?? 0.0;
    return data;
  }
}
