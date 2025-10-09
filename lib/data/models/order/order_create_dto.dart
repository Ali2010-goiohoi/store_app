class OrderCreateDto {
  final int productId;
  final int quantity;

  OrderCreateDto({
    required this.productId,
    required this.quantity,
  });

  Map<String, dynamic> toJson() => {
    "productId": productId,
    "quantity": quantity,
  };
}
