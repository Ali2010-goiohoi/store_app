import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../common/managers/cart_cubit.dart';
import '../../common/managers/cart_state.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_bottom_nav_bar.dart';
import '../widgets/empty_cart_view.dart';
import '../widgets/cart_summary.dart';
import '../widgets/cart_item_card.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "My Cart",
        active: 3,
      ),
      body: BlocBuilder<MyCartCubit, MyCartState>(
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.cart == null || state.cart!.items.isEmpty) {
            return const EmptyCartView();
          }

          final cart = state.cart!;
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: cart.items.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) =>
                      CartItemCard(item: cart.items[index]),
                ),
              ),
              CartSummary(cart: cart),
            ],
          );
        },
      ),
      bottomNavigationBar: const CustomBottomNavBar(isActive: 3),
    );
  }
}
