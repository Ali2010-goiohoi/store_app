import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/categories_repositories.dart';
import '../../../data/repositories/product_repositories.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required CategoriesRepository categoriesRep,
    required ProductRepositories productRepo,
  }) : _categoriesRepo = categoriesRep,
       _productRepo = productRepo,
       super(HomeState.initial()) {
    fetchCategories();
    fetchProducts();
  }

  final CategoriesRepository _categoriesRepo;
  final ProductRepositories _productRepo;

  Future<void> fetchCategories() async {
    emit(state.copyWith(loading: true, errorMessage: null));

    var result = await _categoriesRepo.getCategories();
    result.fold(
      (error) => emit(state.copyWith(errorMessage: error.toString(), loading: false)),
      (success) => emit(state.copyWith(categories: success, loading: false)),
    );
  }

  Future<void> fetchProducts({int? categoryId}) async {
    emit(state.copyWith(loadingProduct: true, errorProduct: null));

    var result = await _productRepo.getProduct(categoryId == -1 ? {} : {"CategoryId": categoryId});
    result.fold(
      (error) => emit(state.copyWith(errorProduct: error.toString(), loadingProduct: false)),
      (success) => emit(state.copyWith(product: success, loadingProduct: false, isSellect: categoryId)),
    );
  }
}
