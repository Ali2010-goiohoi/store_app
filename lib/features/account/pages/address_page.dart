import 'package:flutter/material.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_bottom_nav_bar.dart';


class AddressPage extends StatelessWidget {
  const AddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(
        title: "Address Book",
        action: true,
        active: 4,
      ),
      bottomNavigationBar: CustomBottomNavBar(isActive: 4),
      body: Center(child: Text("Address Book Page")),
    );
  }
}






