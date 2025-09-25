import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/cart_repository.dart';
import 'cart_state.dart';

class MyCartCubit extends Cubit<MyCartState> {
  final CartRepository _cartRepo;

  MyCartCubit({required CartRepository cartRepo})
      : _cartRepo = cartRepo,
        super(MyCartState.initial()) {
    fetchCartItems();
  }


  Future<void> fetchCartItems() async {
    emit(state.copyWith(loading: true));
    final result = await _cartRepo.getCartItems();

    result.fold(
          (error) => emit(
          state.copyWith(errorMessage: error.toString(), loading: false)), // Exception -> String
          (cart) => emit(state.copyWith(cart: cart, loading: false)),
    );
  }

  /// Item qo‘shish
  Future<void> addItem({required int productId, required int sizeId}) async {
    final result = await _cartRepo.addItem(productId: productId, sizeId: sizeId);

    result.fold(
          (error) => emit(state.copyWith(errorMessage: error.toString())),
          (success) => fetchCartItems(), // qo‘shilgandan keyin yangilash
    );
  }

  /// Item o‘chirish
  Future<void> removeItem({required int id}) async {
    final result = await _cartRepo.deleteItem(id: id);

    result.fold(
          (error) => emit(state.copyWith(errorMessage: error.toString())),
          (success) => fetchCartItems(), // o‘chirilgandan keyin yangilash
    );
  }
}
