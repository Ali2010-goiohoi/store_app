import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/card/card_model.dart';
import '../../../data/repositories/card_repository.dart';
import 'card_state.dart';

class CardCubit extends Cubit<CardState> {
  final CardsRepository repo;

  CardCubit({required this.repo}) : super(CardState.initial()) {
    fetchCards();
  }

  Future<void> fetchCards() async {
    emit(state.copyWith(loading: true, errorMessage: null));
    final result = await repo.getCards();
    result.fold(
          (error) => emit(state.copyWith(loading: false, errorMessage: error.toString())),
          (cards) => emit(state.copyWith(loading: false, cards: cards)),
    );
  }

  Future<void> addCard(CardModel card) async {
    emit(state.copyWith(actionLoading: true, errorMessage: null));
    final result = await repo.createCard(card.toJson());
    result.fold(
          (error) => emit(state.copyWith(actionLoading: false, errorMessage: error.toString())),
          (_) => fetchCards(),
    );
  }

  Future<void> deleteCard(int id) async {
    emit(state.copyWith(actionLoading: true, errorMessage: null));
    final result = await repo.deleteCard(id);
    result.fold(
          (error) => emit(state.copyWith(actionLoading: false, errorMessage: error.toString())),
          (_) {
        final updated = state.cards.where((c) => c.id != id).toList();
        emit(state.copyWith(cards: updated, actionLoading: false));
      },
    );
  }
}
