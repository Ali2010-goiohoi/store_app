class AddCartItemRequest {
  final int productId;
  final int sizeId;
  final int quantity;

  AddCartItemRequest({
    required this.productId,
    required this.sizeId,
    this.quantity = 1,
  });

  Map<String, dynamic> toJson() {
    return {
      "productId": productId,
      "sizeId": sizeId,
      "quantity": quantity,
    };
  }
}
