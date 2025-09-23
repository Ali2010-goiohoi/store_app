import '../../core/client.dart';
import '../../core/utils/result.dart';
import '../models/product_models/product_detail_model.dart';
import '../models/product_models/product_model.dart';

class ProductRepositories {
  ProductRepositories({
    required ApiClient client,
  }) : _client = client;
  final ApiClient _client;

  Future<Result<List<ProductModel>>> getProduct(Map<String, dynamic> queryParams) async {
    var response = await _client.get<List>("/products/list",queryParams: queryParams);
    return response.fold(
          (error) => Result.error(error),
          (value) => Result.ok(value.map((item)=> ProductModel.fromJson(item)).toList()),
    );
  }
  
  Future<Result<ProductDetailModel>> getProductDetail({required int id})async{
    var response = await _client.get("/products/detail/$id");
    return response.fold(
          (error) => Result.error(error),
          (val) => Result.ok(ProductDetailModel.fromJson(val as Map<String, dynamic>)),
    );
  }
  
  Future<Result<List<ProductModel>>> getSavedProduct() async {
    var response = await _client.get<List>("/products/saved-products");
    return response.fold(
          (error) => Result.error(error),
          (value) => Result.ok(value.map((item)=> ProductModel.fromJson(item)).toList()),
    );
  }
}
