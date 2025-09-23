import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app_flutter/features/product_detail/managers/product_detail_state.dart';
import '../../../data/repositories/product_repositories.dart';
import '../../../data/repositories/reviews_repositories.dart';

class ProductDetailCubit extends Cubit<ProductDetailState> {
  ProductDetailCubit({
    required ProductRepositories productRepo,
    required ReviewsRepositories reviewsRepo,
    required int id,
  }) : _productRepo = productRepo,
       _reviewsRepo = reviewsRepo,
       super(ProductDetailState.initial()) {
    fetchProductDetail(id: id);
    fetchReviews(id: id);
  }

  final ProductRepositories _productRepo;
  final ReviewsRepositories _reviewsRepo;

  Future<void> fetchProductDetail({required int id}) async {
    emit(state.copyWith(loading: true));
    var result = await _productRepo.getProductDetail(id: id);
    result.fold(
      (error) => emit(state.copyWith(errorMessage: error.toString(), loading: false)),
      (success) => emit(state.copyWith(detail: success, loading: false)),
    );
  }

  Future<void> fetchReviews({required int id}) async {
    emit(state.copyWith(revLoading: true));
    var result = await _reviewsRepo.getReviews(id: id);
    result.fold(
      (error) => emit(state.copyWith(errorReviews: error.toString(), revLoading: false)),
      (success) => emit(state.copyWith(reviews: success, revLoading: false)),
    );
  }
}
