import 'package:store_app_flutter/core/utils/result.dart';
import '../../core/client.dart';
import '../models/card/card_model.dart';

class CardsRepository {
  final ApiClient client;
  CardsRepository({required this.client});

  Future<Result<List<CardModel>>> getCards() async {
    final result = await client.get('/cards/list');
    return result.fold(
          (error) => Result.error(error),
          (data) {
        final list = (data as List)
            .map((e) => CardModel.fromJson(e))
            .toList();
        return Result.ok(list);
      },
    );
  }

  Future<Result<void>> createCard(Map<String, dynamic> data) async {
    final result = await client.post('/cards/create', data: data);
    return result.fold(
          (error) => Result.error(error),
          (_) => const Result.ok(null),
    );
  }

  Future<Result<void>> deleteCard(int id) async {
    final result = await client.delete('/cards/delete/$id');
    return result.fold(
          (error) => Result.error(error),
          (_) => const Result.ok(null),
    );
  }
}
