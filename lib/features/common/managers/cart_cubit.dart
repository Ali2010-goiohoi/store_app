import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/cart/add_cart_Item_request_model.dart';
import '../../../data/repositories/cart_repository.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository repository;
  CartCubit({required this.repository}) : super(CartState());

  /// 🔹 Savatni yuklash
  Future<void> loadCart() async {
    emit(state.copyWith(loading: true));
    try {
      final cart = await repository.fetchCart();
      emit(CartState(cart: cart));
    } catch (e) {
      emit(CartState(error: e.toString()));
    }
  }

  /// 🔹 Savatga mahsulot qo‘shish
  Future<void> addProduct(int productId, int sizeId, {int quantity = 1}) async {
    try {
      final request = AddCartItemRequest(
        productId: productId,
        sizeId: sizeId,
        quantity: quantity,
      );
      final cart = await repository.addCartItem(request);
      emit(CartState(cart: cart));
    } catch (e) {
      emit(CartState(error: e.toString(), cart: state.cart));
    }
  }

  /// 🔹 Savatdan mahsulotni o‘chirish
  Future<void> deleteCartItem(int id) async {
    try {
      await repository.deleteCartItem(id);
      await loadCart(); // qaytadan savatni yangilaymiz
    } catch (e) {
      emit(CartState(error: e.toString(), cart: state.cart));
    }
  }
}
