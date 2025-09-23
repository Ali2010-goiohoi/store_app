import 'package:equatable/equatable.dart';
import '../../../data/models/notifications_models/notifications_model.dart';
class NotificationsState extends Equatable {
  final String? errorMessage;
  final bool loading;
  final List<NotificationsModel> notificationsToday, notificationsYesterday, notificationsOld;

  const NotificationsState({
    required this.errorMessage,
    required this.loading,
    required this.notificationsToday,
    required this.notificationsYesterday,
    required this.notificationsOld,
  });

  factory NotificationsState.initial() => NotificationsState(
    errorMessage: null,
    loading: true,
    notificationsToday: [],
    notificationsYesterday: [],
    notificationsOld: [],
  );

  NotificationsState copyWith({
    String? errorMessage,
    bool? loading,
    List<NotificationsModel>? notificationsToday,
    List<NotificationsModel>? notificationsYesterday,
    List<NotificationsModel>? notificationsOld,
  }) => NotificationsState(
    errorMessage: errorMessage ?? this.errorMessage,
    loading: loading ?? this.loading,
    notificationsToday: notificationsToday ?? this.notificationsToday,
    notificationsYesterday: notificationsYesterday ?? this.notificationsYesterday,
    notificationsOld: notificationsOld ?? this.notificationsOld,
  );

  @override
  List<Object?> get props => [errorMessage, loading, notificationsToday, notificationsYesterday, notificationsOld];
}
