import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/routers.dart';
import '../../card/managers/card_cubit.dart';
import '../../card/managers/card_state.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_bottom_nav_bar.dart';
import '../../../data/models/card/card_model.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  int? selectedCardIndex;

  @override
  void initState() {
    super.initState();
    context.read<CardCubit>().fetchCards();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Payment Method",
        action: true,
        active: 4,
      ),
      bottomNavigationBar: const CustomBottomNavBar(isActive: 4),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<CardCubit, CardState>(
          builder: (context, state) {
            if (state.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.errorMessage != null) {
              return Center(child: Text(state.errorMessage!));
            }

            final List<CardModel> cards = state.cards;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Saved Cards",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),

                // Cards list
                if (cards.isEmpty)
                  const Text("No cards added yet")
                else
                  ...List.generate(cards.length, (index) {
                    final card = cards[index];
                    final isSelected = selectedCardIndex == index;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isSelected ? Colors.black : Colors.grey.shade300,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            // oddiy qilib visa icon ishlatib qo‘yish mumkin
                            "assets/icons/bxl-visa.svg",
                            height: 30,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              "**** **** **** ${card.cardNumber.substring(card.cardNumber.length - 4)}",
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Radio<int>(
                            value: index,
                            groupValue: selectedCardIndex,
                            activeColor: Colors.black,
                            onChanged: (val) {
                              setState(() {
                                selectedCardIndex = val!;
                              });
                            },
                          ),
                        ],
                      ),
                    );
                  }),

                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    side: BorderSide(color: Colors.grey.shade400),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () async {
                    final result = await context.push(Routers.card);
                    if (result == true) {
                      context.read<CardCubit>().fetchCards(); // yangi card qo‘shilganda refresh
                    }
                  },
                  icon: const Icon(Icons.add, color: Colors.black),
                  label: const Text(
                    "Add New Card",
                    style: TextStyle(color: Colors.black),
                  ),
                ),

                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: selectedCardIndex == null
                        ? null
                        : () {
                      final selectedCard = cards[selectedCardIndex!];
                      Navigator.pop(context, selectedCard); // tanlangan kartani qaytaramiz
                    },
                    child: const Text(
                      "Apply",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
