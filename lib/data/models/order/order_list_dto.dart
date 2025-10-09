class OrderListDto {
  final int id;
  final int productId;
  final int quantity;
  final String status;

  OrderListDto({
    required this.id,
    required this.productId,
    required this.quantity,
    required this.status,
  });

  factory OrderListDto.fromJson(Map<String, dynamic> json) {
    return OrderListDto(
      id: json["id"],
      productId: json["productId"],
      quantity: json["quantity"],
      status: json["status"] ?? "pending",
    );
  }
}
