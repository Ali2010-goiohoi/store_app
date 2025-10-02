import 'package:flutter/material.dart';
import 'package:store_app_flutter/core/utils/app_colors.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_bottom_nav_bar.dart';

class NotificationsPageDetail extends StatefulWidget {
  const NotificationsPageDetail({super.key});

  @override
  State<NotificationsPageDetail> createState() =>
      _NotificationsPageDetailState();
}

class _NotificationsPageDetailState extends State<NotificationsPageDetail> {
   bool _generalNotifications = true;
  bool _sound = true;
  bool _vibrate = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Notifications",
        action: true,
        active: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView(
          children: [
            SizedBox(height: 13),
            _customDivider(),
            SizedBox(height: 13),
            _buildSwitchTile(
                title: "General Notifications",
                value: _generalNotifications,
                onChanged: (val) => setState(() => _generalNotifications = val),
            ),
            SizedBox(height: 13),
            _customDivider(),
            SizedBox(height: 13),
            _buildSwitchTile(
              title: "Sound",
              value: _sound,
              onChanged: (val) => setState(() => _sound = val),
            ),
            SizedBox(height: 13),
            _customDivider(),
            SizedBox(height: 13),
            _buildSwitchTile(
              title: "Vibrate",
              value: _vibrate,
              onChanged: (val) => setState(() => _vibrate = val),
            ),
            _customDivider(),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(isActive: 4),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(fontSize: 16),
      ),
      trailing: Switch(value: value, onChanged: onChanged),
    );
  }

  Widget _customDivider() {
    return Center(
      child: Container(
        width: 385,
        height: 2,
        color: AppColors.deviGrey,
      ),
    );
  }
}
