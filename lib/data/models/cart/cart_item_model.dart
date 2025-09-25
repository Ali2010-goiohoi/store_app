class CartItemModel {
  final int id;
  final int productId;
  final String title;
  final String size;
  final double price;
  final String image;
  final int quantity;

  CartItemModel({
    required this.id,
    required this.productId,
    required this.title,
    required this.size,
    required this.price,
    required this.image,
    required this.quantity,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'],
      productId: json['productId'],
      title: json['title'],
      size: json['size'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "productId": productId,
    "title": title,
    "size": size,
    "price": price,
    "image": image,
    "quantity": quantity,
  };
}
