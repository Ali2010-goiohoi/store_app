import 'dart:ui';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/user_repositories.dart';
import 'like_state.dart';

class LikeCubit extends Cubit<LikeState> {
  LikeCubit({required UserRepositories userRepo})
      : _userRepo = userRepo,
        super(LikeState.initial());

  final UserRepositories _userRepo;

  void saveLike({required int id, VoidCallback? onSuccess}) async {
    var data = await _userRepo.save(id: id);
    data.fold(
          (error) => emit(state.copyWith(errorSave: error.toString())),
          (success) {
        final updated = Map<int, bool>.from(state.likedProducts);
        updated[id] = true;
        emit(state.copyWith(likedProducts: updated));
        onSuccess?.call();
      },
    );
  }

  void unsaveLike({required int id, VoidCallback? onSuccess}) async {
    var data = await _userRepo.unsave(id: id);
    data.fold(
          (error) => emit(state.copyWith(errorUnsave: error.toString())),
          (success) {
        final updated = Map<int, bool>.from(state.likedProducts);
        updated[id] = false;
        emit(state.copyWith(likedProducts: updated));
        onSuccess?.call();
      },
    );
  }
}
