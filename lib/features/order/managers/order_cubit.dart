import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/order/order_create_dto.dart';
import '../../../data/repositories/order_repository.dart';
import 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  final OrderRepository repository;

  OrderCubit({required this.repository}) : super(OrderInitial());

  Future<void> fetchOrders() async {
    emit(OrderLoading());
    final result = await repository.getOrders();
    result.fold(
          (error) => emit(OrderError(error.toString())),
          (orders) => emit(OrderLoaded(orders)),
    );
  }

  Future<void> addOrder(OrderCreateDto dto) async {
    emit(OrderLoading());
    final result = await repository.createOrder(dto);
    result.fold(
          (error) => emit(OrderError(error.toString())),
          (_) => emit(const OrderActionSuccess("Order created successfully")),
    );
    fetchOrders();
  }

  Future<void> deleteOrder(int id) async {
    emit(OrderLoading());
    final result = await repository.deleteOrder(id);
    result.fold(
          (error) => emit(OrderError(error.toString())),
          (_) => emit(const OrderActionSuccess("Order deleted successfully")),
    );
    fetchOrders();
  }
}
