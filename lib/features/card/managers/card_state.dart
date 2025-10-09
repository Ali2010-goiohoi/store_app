import '../../../data/models/card/card_model.dart';

class CardState {
  final bool loading;
  final bool actionLoading;
  final String? errorMessage;
  final List<CardModel> cards;

  const CardState({
    required this.loading,
    required this.actionLoading,
    required this.errorMessage,
    required this.cards,
  });

  factory CardState.initial() => const CardState(
    loading: false,
    actionLoading: false,
    errorMessage: null,
    cards: [],
  );

  CardState copyWith({
    bool? loading,
    bool? actionLoading,
    String? errorMessage,
    List<CardModel>? cards,
  }) {
    return CardState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      errorMessage: errorMessage,
      cards: cards ?? this.cards,
    );
  }
}
