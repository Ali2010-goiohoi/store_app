import 'package:flutter/material.dart';
import '../../../../data/models/cart/cart_model.dart';

class OrderSummarySection extends StatelessWidget {
  final CartModel cart;
  const OrderSummarySection({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Order Summary",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        _summaryRow("Sub-total", cart.subTotal),
        _summaryRow("VAT (%)", cart.vat),
        _summaryRow("Shipping fee", cart.shippingFee),
        const Divider(thickness: 1, height: 32),
        _summaryRow("Total", cart.total, bold: true),
      ],
    );
  }

  Widget _summaryRow(String label, double value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            "\$${value.toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: 16,
              fontWeight: bold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
