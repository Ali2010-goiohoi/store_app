import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/notifications_models/notifications_model.dart';
import '../../../data/repositories/notifications_repositories.dart';
import 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit({
    required NotificationsRepositories notificationsRepo,
  }) : _notificationsRepo = notificationsRepo,
       super(NotificationsState.initial()) {
    fetchNotifications();
  }

  final NotificationsRepositories _notificationsRepo;

  Future<void> fetchNotifications() async {
    emit(state.copyWith(loading: true));

    var result = await _notificationsRepo.getNotifications();

    result.fold(
          (error) => emit(
        state.copyWith(errorMessage: error.toString(), loading: false),
      ),
          (success) {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final yesterday = today.subtract(const Duration(days: 1));


        List<NotificationsModel> todayNotifications = [];
        List<NotificationsModel> yesterdayNotifications = [];
        List<NotificationsModel> oldNotifications = [];
        for (final notif in success) {
          final notifDate = DateTime.parse(notif.date);
          final notifDay = DateTime(notifDate.year, notifDate.month, notifDate.day);

          if (notifDay == today) {
            todayNotifications.add(notif);
          } else if (notifDay == yesterday) {
            yesterdayNotifications.add(notif);
          } else {
            oldNotifications.add(notif);
          }
        }

        emit(state.copyWith(
          loading: false,
          errorMessage: null,
          notificationsToday: todayNotifications,
          notificationsYesterday: yesterdayNotifications,
          notificationsOld: oldNotifications,
        ));
      },
    );
  }

}
