import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/routers.dart';
import '../../../core/utils/app_svg.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_bottom_nav_bar.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Account",
        onPressed: () => context.pop(),
        action: true,
        active: 4,
      ),
      bottomNavigationBar: const CustomBottomNavBar(isActive: 4),
      body: ListView(
        children: [
          const SizedBox(height: 10),
          _buildItem(context, icon: AppSvgs.box, text: "My Orders", route: Routers.orders),
          _buildItem(context, icon: AppSvgs.details, text: "My Details", route: Routers.details),
          _buildItem(context, icon: AppSvgs.address, text: "Address Book", route: Routers.address),
          _buildItem(context, icon: AppSvgs.cardDuotone, text: "Payment Methods", route: Routers.payment),
          _buildItem(context, icon: AppSvgs.bell, text: "Notifications", route: Routers.notifications),
          const Divider(),
          _buildItem(context, icon: AppSvgs.question, text: "FAQs", route: Routers.faqs),
          _buildItem(context, icon: AppSvgs.headphones, text: "Help Center", route: Routers.help),
          const Divider(),
          _buildItem(
            context,
            icon: AppSvgs.logout,
            text: "Logout",
            isLogout: true,
            onTap: () {
            },
          ),
        ],
      ),
    );
  }

  Widget _buildItem(
      BuildContext context, {
        required String icon,
        required String text,
        String? route,
        VoidCallback? onTap,
        bool isLogout = false,
      }) {
    return ListTile(
      leading: SvgPicture.asset(
        icon,
        width: 24,
        height: 24,
        color: isLogout ? Colors.red : Colors.black,
      ),
      title: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          color: isLogout ? Colors.red : Colors.black,
        ),
      ),
      trailing: isLogout
          ? null
          : SvgPicture.asset(AppSvgs.go, width: 20, height: 20),
      onTap: onTap ?? () {
        if (route != null) context.push(route);
      },
    );
  }
}
