import 'package:equatable/equatable.dart';

import '../../../data/models/cart/cart_model.dart';

class MyCartState extends Equatable {
  final bool loading;
  final CartModel? cart;
  final String? errorMessage;

  const MyCartState({
    required this.loading,
    this.cart,
    this.errorMessage,
  });

  factory MyCartState.initial() => MyCartState(
    loading: true,
    cart: null,
    errorMessage: null,
  );

  MyCartState copyWith({
    bool? loading,
    CartModel? cart,
    String? errorMessage,
  }) =>
      MyCartState(
        loading: loading ?? this.loading,
        cart: cart ?? this.cart,
        errorMessage: errorMessage,
      );

  @override
  List<Object?> get props => [loading, cart ?? [], errorMessage];
}
