
import '../../../data/models/address/address_model.dart';

abstract class AddressState {}

class AddressInitial extends AddressState {}

class AddressLoading extends AddressState {}

class AddressLoaded extends AddressState {
  final List<AddressModel> addresses;
  AddressLoaded(this.addresses);
}

class AddressSuccess extends AddressState {
  final String message;
  AddressSuccess(this.message);
}

class AddressError extends AddressState {
  final String message;
  AddressError(this.message);
}
