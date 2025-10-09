import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app_flutter/data/repositories/product_repositories.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit({required ProductRepositories productRepo}) : super(const SearchState());

  Future<void> search(String query) async {
    emit(state.copyWith(loading: true, query: query, errorMessage: null));

    try {
      // 🔹 Backend API chaqirish joyi (hozircha bo‘sh)
      await Future.delayed(const Duration(seconds: 1));

      // ⚠️ API dan keladigan natijalar keyin qo‘shiladi
      emit(state.copyWith(
        loading: false,
        products: [], // hozircha bo‘sh list
      ));
    } catch (e) {
      emit(state.copyWith(
        loading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  /// 🔄 Natijalarni tozalash
  void clearResults() {
    emit(state.copyWith(query: '', products: []));
  }
}
