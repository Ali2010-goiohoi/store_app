import '../../core/client.dart';
import '../../core/utils/result.dart';
import '../models/reviews_models/reviews_model.dart';

class ReviewsRepositories {
  ReviewsRepositories({
    required ApiClient client,
  }) : _client = client;
  final ApiClient _client;

  Future<Result<List<ReviewsModel>>> getReviews({required int id}) async {
    var response = await _client.get<List>("/reviews/list/$id");
    return response.fold(
      (error) => Result.error(error),
      (val) => Result.ok(val.map((item) => ReviewsModel.fromJson(item)).toList()),
    );
  }
}
