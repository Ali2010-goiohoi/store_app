import '../../core/client.dart';
import '../models/cart/add_cart_Item_request_model.dart';
import '../models/cart/cart_model.dart';

class CartRepository {
  final ApiClient client;
  CartRepository({required this.client});

  Future<Cart> fetchCart() async {
    final result = await client.get<Map<String, dynamic>>('/my-cart/my-cart-items');
    return result.fold(
          (error) => throw error,
          (data) => Cart.fromJson(data),
    );
  }

  Future<void> deleteCartItem(int id) async {
    final result = await client.delete('/my-cart/delete/$id');
    return result.fold(
          (error) => throw error,
          (_) => null,
    );
  }

  Future<Cart> addCartItem(AddCartItemRequest request) async {
    final result = await client.post<Map<String, dynamic>>(
      '/api/v1/my-cart/add-item',
      data: request.toJson(),
    );
    return result.fold(
          (error) => throw error,
          (data) => Cart.fromJson(data),
    );
  }
}
