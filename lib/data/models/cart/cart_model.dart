import 'cart_item_model.dart';

class Cart {
  final List<CartItem> items;
  final int subTotal;
  final int vat;
  final int shippingFee;
  final int total;

  Cart({
    required this.items,
    required this.subTotal,
    required this.vat,
    required this.shippingFee,
    required this.total,
  });

  factory Cart.fromJson(Map<String, dynamic> json) {
    return Cart(
      items: (json['items'] as List)
          .map((e) => CartItem.fromJson(e))
          .toList(),
      subTotal: json['subTotal'],
      vat: json['vat'],
      shippingFee: json['shippingFee'],
      total: json['total'],
    );
  }
}
