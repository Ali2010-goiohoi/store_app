import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/routers.dart';
import '../../../core/utils/app_style.dart';
import '../../../core/utils/app_svg.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.onPressed,
    this.action = true,
    required this.active,
  });

  final String title;
  final VoidCallback? onPressed;
  final bool action;
  final int active;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      leadingWidth: 75,
      leading: Center(
        child: IconButton(
          onPressed: onPressed ??
                  () async {
                final popped = await Navigator.maybePop(context);
                if (!popped) {
                  // agar pop bo‘lmasa, home page ga qaytaramiz
                  context.go(Routers.home);
                }
              },
          icon: SvgPicture.asset(AppSvgs.backArrow),
        ),
      ),
      centerTitle: true,
      title: Text(
        title,
        style: AppStyles.w600s25,
      ),
      actions: action
          ? [
        IconButton(
          onPressed: () {
            context.push(Routers.notifications, extra: {"index": active});
          },
          icon: SvgPicture.asset(AppSvgs.bell),
        ),
        SizedBox(width: 25.w),
      ]
          : [],
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 56.h);
}
