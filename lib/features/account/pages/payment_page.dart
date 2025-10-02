import 'package:flutter/material.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_bottom_nav_bar.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(
        title: "Payment Methods",
        action: true,
        active: 4,
      ),
      bottomNavigationBar: CustomBottomNavBar(isActive: 4),
      body: Center(child: Text("Payment Methods Page")),
    );
  }
}