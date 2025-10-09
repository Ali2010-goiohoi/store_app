import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_style.dart';
import '../../../data/models/card/card_model.dart';
import '../managers/card_cubit.dart';
import '../managers/card_state.dart';
import 'new_card_page.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Payment Card"),
        centerTitle: true,
      ),
      body: BlocBuilder<CardCubit, CardState>(
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.errorMessage != null) {
            return Center(child: Text("Error: ${state.errorMessage}"));
          }
          if (state.cards.isEmpty) {
            return const Center(child: Text("No cards added yet."));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.cards.length,
            itemBuilder: (context, index) {
              final card = state.cards[index];
              return CardItem(card: card);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () async {
          final added = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NewCardPage()),
          );
          if (added == true) {
            // Refresh list when a new card is added
            context.read<CardCubit>().fetchCards();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class CardItem extends StatelessWidget {
  final CardModel card;
  const CardItem({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      tileColor: Colors.grey[200],
      title: Text(
        "**** **** **** ${card.cardNumber.substring(card.cardNumber.length - 4)}",
      ),
      subtitle: Text("Expiry: ${card.expiryDate}", ),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () => context.read<CardCubit>().deleteCard(card.id!),
      ),
      onTap: () {
        Navigator.pop(context, card); // return selected card
      },
    );
  }
}
