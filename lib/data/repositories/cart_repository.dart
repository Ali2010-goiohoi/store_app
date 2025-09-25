import '../../core/client.dart';
import '../../core/utils/result.dart';
import '../models/cart/cart_model.dart';

class CartRepository {
  final ApiClient _client;

  CartRepository({required ApiClient client}) : _client = client;

  Future<Result<CartModel>> getCartItems() async {
    final response = await _client.get<Map<String, dynamic>>("/my-cart/my-cart-items");
    return response.fold(
          (error) => Result.error(error),
          (data) => Result.ok(CartModel.fromJson(data)),
    );
  }

  Future<Result<bool>> addItem({required int productId, required int sizeId}) async {
    final data = {
      "productId": productId,
      "sizeId": sizeId,
    };
    final response = await _client.post("/my-cart/add-item", data: data); // body -> data
    return response.fold(
          (error) => Result.error(error),
          (val) => Result.ok(true),
    );
  }

  Future<Result<bool>> deleteItem({required int id}) async {
    final response = await _client.delete("/my-cart/delete/$id");
    return response.fold(
          (error) => Result.error(error),
          (val) => Result.ok(true),
    );
  }
}
