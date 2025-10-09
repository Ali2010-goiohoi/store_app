import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/app_svg.dart';
import '../../../../core/router/routers.dart';

class PaymentMethodSection extends StatelessWidget {
  final int selectedIndex;
  final String? selectedCard;
  final void Function(int, String?) onChanged;

  const PaymentMethodSection({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
    this.selectedCard,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Payment Method",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            _paymentButton("Card", AppSvgs.cardDuotone, 0),
            const SizedBox(width: 12),
            _paymentButton("Cash", AppSvgs.cash, 1),
            const SizedBox(width: 12),
            _paymentButton("Apple Pay", AppSvgs.logosApplePay, 2),
          ],
        ),

        const SizedBox(height: 12),
        if (selectedIndex == 0)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                SvgPicture.asset(AppSvgs.bxlVisa, height: 30),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    selectedCard ?? "**** **** **** 2512",
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    final result = await context.push(Routers.card);
                    if (result != null && result is String) {
                      onChanged(0, result);
                    }
                  },
                  child: SvgPicture.asset(AppSvgs.edit, height: 20),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _paymentButton(String text, String icon, int index) {
    final isSelected = selectedIndex == index;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => onChanged(index, null),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected ? Colors.black : Colors.grey.shade300,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
            color: isSelected ? Colors.black : Colors.white,
          ),
          child: Column(
            children: [
              SvgPicture.asset(
                icon,
                height: 24,
                color: isSelected ? Colors.white : Colors.black,
              ),
              const SizedBox(height: 6),
              Text(
                text,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}