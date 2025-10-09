import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/card/card_model.dart';
import '../../../data/models/cart/cart_model.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../card/pages/payment_page.dart';
import '../../card/managers/card_cubit.dart';
import '../widgets/delivery_address_section.dart';
import '../widgets/order_summary_section.dart';
import '../widgets/promo_and_place_order_section.dart';

class CheckoutPage extends StatefulWidget {
  final CartModel cart;
  const CheckoutPage({super.key, required this.cart});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  CardModel? selectedCard;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Checkout", active: 0,),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DeliveryAddressSection(),
            const SizedBox(height: 16),
            OrderSummarySection(cart: widget.cart),
            const SizedBox(height: 16),
            _buildPaymentSection(context),
            const SizedBox(height: 16),
            PromoAndPlaceOrderSection(
              onPlaceOrder: () {
                if (selectedCard == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please select a payment card")),
                  );
                } else {
                  // Place order logic
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Order placed using ${selectedCard!.cardNumber}"),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentSection(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final card = await Navigator.push<CardModel>(
          context,
          MaterialPageRoute(
            builder: (_) => BlocProvider.value(
              value: context.read<CardCubit>(),
              child: const PaymentPage(),
            ),
          ),
        );
        if (card != null) {
          setState(() => selectedCard = card);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey[200],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedCard == null
                  ? "Select Payment Method"
                  : "**** **** **** ${selectedCard!.cardNumber.substring(selectedCard!.cardNumber.length - 4)}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const Icon(Icons.arrow_forward_ios, size: 18),
          ],
        ),
      ),
    );
  }
}
