import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/app_svg.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_bottom_nav_bar.dart';
import '../../common/widgets/empty_state_widget.dart';
import '../managers/notifications_cubit.dart';
import '../managers/notifications_state.dart';
import '../widgets/notifications_day_widgets.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: CustomAppBar(
        title: "Notifications",
        action: false,
        onPressed: () {
          context.pop();
        },
        active: 5,
      ),
      body: BlocProvider(
        create: (context) => NotificationsCubit(notificationsRepo: context.read()),
        child: BlocBuilder<NotificationsCubit, NotificationsState>(
          builder: (context, state) =>
              (state.notificationsToday.isEmpty && state.notificationsYesterday.isEmpty && state.notificationsOld.isEmpty)
              ? EmptyStateWidget(
                  title1: "You haven’t gotten any notifications yet!",
                  title2: "We’ll alert you when something cool happens.",
                  svg: AppSvgs.bellDuotone,
                )
              : SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(24.w, 0, 25.w, 100.h),
                    child: Column(
                      children: [
                        NotificationsDayWidgets(
                          state: state.notificationsToday,
                          title: 'Today',
                          day: 1,
                        ),
                        NotificationsDayWidgets(
                          state: state.notificationsYesterday,
                          title: 'Yesterday',
                          day: 2,
                        ),
                        NotificationsDayWidgets(
                          state: state.notificationsOld,
                          title: 'The Old Days',
                          day: 3,
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(isActive: index),
    );
  }
}
