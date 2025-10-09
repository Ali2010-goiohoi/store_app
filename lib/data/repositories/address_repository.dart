import '../../core/client.dart';
import '../../core/utils/result.dart';
import '../models/address/address_model.dart';

class AddressRepository {
  final ApiClient client;

  AddressRepository({required this.client});

  Future<Result<List<AddressModel>>> getAddresses() async {
    final result = await client.get<List<dynamic>>('/addresses/list');
    return result.fold(
          (error) => Result.error(error),
          (data) => Result.ok(
        data.map((e) => AddressModel.fromJson(e)).toList(),
      ),
    );
  }

  Future<Result<void>> createAddress(AddressModel model) async {
    final result = await client.post<Map<String, dynamic>>(
      '/addresses/create',
      data: model.toJson(),
    );
    return result.fold(
          (error) => Result.error(error),
          (data) => const Result.ok(null),
    );
  }
}
