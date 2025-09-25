import 'package:equatable/equatable.dart';

class LikeState extends Equatable {
  final Map<int, bool> likedProducts; // productId -> isLiked
  final String? errorSave;
  final String? errorUnsave;

  const LikeState({
    required this.likedProducts,
    this.errorSave,
    this.errorUnsave,
  });

  factory LikeState.initial() {
    return const LikeState(
      likedProducts: {},
      errorSave: null,
      errorUnsave: null,
    );
  }

  LikeState copyWith({
    Map<int, bool>? likedProducts,
    String? errorSave,
    String? errorUnsave,
  }) {
    return LikeState(
      likedProducts: likedProducts ?? this.likedProducts,
      errorSave: errorSave,
      errorUnsave: errorUnsave,
    );
  }

  @override
  List<Object?> get props => [likedProducts, errorSave, errorUnsave];
}
