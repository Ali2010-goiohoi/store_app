import 'cart_item_model.dart';

class CartModel {
  final List<CartItemModel> items;
  final double subTotal;
  final double vat;
  final double shippingFee;
  final double total;

  CartModel({
    required this.items,
    required this.subTotal,
    required this.vat,
    required this.shippingFee,
    required this.total,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final items = (json['items'] as List)
        .map((e) => CartItemModel.fromJson(e))
        .toList();

    return CartModel(
      items: items,
      subTotal: (json['subTotal'] as num).toDouble(),
      vat: (json['vat'] as num).toDouble(),
      shippingFee: (json['shippingFee'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    "items": items.map((e) => e.toJson()).toList(),
    "subTotal": subTotal,
    "vat": vat,
    "shippingFee": shippingFee,
    "total": total,
  };
}
