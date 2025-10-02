import 'package:flutter/material.dart';
import 'package:store_app_flutter/core/utils/app_colors.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_bottom_nav_bar.dart';
import '../../../core/utils/app_svg.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  Widget _buildHelpItem(String icon, String title) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.deviGrey, width: 1),
        color: Colors.white,
      ),
      child: Row(
        children: [
          SvgPicture.asset(icon, width: 24, height: 24),
          const SizedBox(width: 16),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _customDivider() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      height: 1,
      width: double.infinity,
      color: AppColors.deviGrey,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Help Center",
        action: true,
        active: 4,
      ),
      bottomNavigationBar: const CustomBottomNavBar(isActive: 4),
      body: ListView(
        children: [
          _customDivider(),
           SizedBox(height: 20),
          _buildHelpItem(AppSvgs.headphones, "Customer Support"),
          _buildHelpItem(AppSvgs.whatsapp, "WhatsApp"),
          _buildHelpItem(AppSvgs.web, "Website"),
          _buildHelpItem(AppSvgs.facebook, "Facebook"),
          _buildHelpItem(AppSvgs.twitter, "Twitter"),
          _buildHelpItem(AppSvgs.instagram, "Instagram"),
        ],
      ),
    );
  }
}
