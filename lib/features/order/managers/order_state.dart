import '../../../data/models/order/order_list_dto.dart';

sealed class OrderState {
  const OrderState();
}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}

class OrderLoaded extends OrderState {
  final List<OrderListDto> orders;
  const OrderLoaded(this.orders);
}

class OrderError extends OrderState {
  final String message;
  const OrderError(this.message);
}

class OrderActionSuccess extends OrderState {
  final String message;
  const OrderActionSuccess(this.message);
}
