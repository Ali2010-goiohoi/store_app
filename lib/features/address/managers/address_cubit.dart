import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/address/address_model.dart';
import '../../../data/repositories/address_repository.dart';
import 'address_state.dart';

class AddressCubit extends Cubit<AddressState> {
  final AddressRepository repository;

  AddressCubit({required this.repository}) : super(AddressInitial());

  Future<void> fetchAddresses() async {
    emit(AddressLoading());
    final result = await repository.getAddresses();
    result.fold(
          (error) => emit(AddressError(error.toString())),
          (addresses) => emit(AddressLoaded(addresses)),
    );
  }

  Future<void> createAddress(AddressModel model) async {
    emit(AddressLoading());
    final result = await repository.createAddress(model);
    result.fold(
          (error) => emit(AddressError(error.toString())),
          (_) => emit(AddressSuccess("Address added successfully")),
    );
  }
}
