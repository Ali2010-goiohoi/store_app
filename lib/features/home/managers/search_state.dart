import 'package:equatable/equatable.dart';
import '../../../data/models/product_models/product_model.dart';

class SearchState extends Equatable {
  final bool loading;
  final String query;
  final List<ProductModel> products;
  final String? errorMessage;

  const SearchState({
    this.loading = false,
    this.query = '',
    this.products = const [],
    this.errorMessage,
  });

  SearchState copyWith({
    bool? loading,
    String? query,
    List<ProductModel>? products,
    String? errorMessage,
  }) {
    return SearchState(
      loading: loading ?? this.loading,
      query: query ?? this.query,
      products: products ?? this.products,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [loading, query, products, errorMessage];
}
