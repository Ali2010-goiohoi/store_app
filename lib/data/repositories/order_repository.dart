import 'package:store_app_flutter/core/utils/result.dart';
import '../../core/client.dart';
import '../models/order/order_create_dto.dart';
import '../models/order/order_list_dto.dart';

class OrderRepository {
  final ApiClient client;

  OrderRepository({required this.client});

  Future<Result<List<OrderListDto>>> getOrders() async {
    final result = await client.get<List<dynamic>>("/orders/list");
    return result.fold(
          (error) => Result.error(error),
          (data) {
        final orders = data.map((e) => OrderListDto.fromJson(e)).toList();
        return Result.ok(orders);
      },
    );
  }

  Future<Result<void>> createOrder(OrderCreateDto dto) async {
    final result = await client.post("/orders/create", data: dto.toJson());
    return result.fold(
          (error) => Result.error(error),
          (_) => const Result.ok(null),
    );
  }

  Future<Result<void>> deleteOrder(int id) async {
    final result = await client.delete("/orders/delete/$id");
    return result.fold(
          (error) => Result.error(error),
          (_) => const Result.ok(null),
    );
  }
}
