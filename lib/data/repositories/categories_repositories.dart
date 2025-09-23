import '../../core/client.dart';
import '../../core/utils/result.dart';
import '../models/categories_models/categories_model.dart';

class CategoriesRepository {
  CategoriesRepository({
    required ApiClient client,
  }) : _client = client;

  final ApiClient _client;

  Future<Result<List<CategoriesModel>>> getCategories() async {
    var response = await _client.get<List>("/categories/list");
    return response.fold(

      (error) => Result.error(error),
      (value) => Result.ok(value.map((item)=> CategoriesModel.fromJson(item)).toList()),
    );
  }

}
