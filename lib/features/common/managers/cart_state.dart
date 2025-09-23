import '../../../data/models/cart/cart_model.dart';

class CartState {
  final Cart? cart;
  final bool loading;
  final String? error;

  const CartState({
    this.cart,
    this.loading = false,
    this.error,
  });

  CartState copyWith({
    Cart? cart,
    bool? loading,
    String? error,
  }) {
    return CartState(
      cart: cart ?? this.cart,
      loading: loading ?? this.loading,
      error: error,
    );
  }
}
