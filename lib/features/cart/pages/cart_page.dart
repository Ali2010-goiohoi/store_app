import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/routers.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_style.dart';
import '../../../core/utils/app_svg.dart';
import '../../common/managers/cart_cubit.dart';
import '../../common/managers/cart_state.dart';
import '../../../data/models/cart/cart_item_model.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_bottom_nav_bar.dart';
import '../../common/widgets/custom_loading.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
    context.read<CartCubit>().loadCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "My Cart", active: 3),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state.loading) return const CustomLoading();


          if (state.error != null) {
            return Center(child: Text("Error: ${state.error}"));
          }

          if (state.cart == null || state.cart!.items.isEmpty) {
            return const Center(child: Text("Savat bo‘sh"));
          }

          final cart = state.cart!;
          final items = cart.items;

          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return CartItemWidget(item: item);
                  },
                ),
              ),

              // summary section
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: Colors.grey.shade300)),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Sub-total", style: TextStyle(fontSize: 16)),
                        Text("\$ ${cart.subTotal}", style: AppStyles.w600s16),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("VAT (%)", style: TextStyle(fontSize: 16)),
                        Text("\$ ${cart.vat}", style: AppStyles.w600s16),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Shipping fee", style: TextStyle(fontSize: 16)),
                        Text("\$ ${cart.shippingFee}", style: AppStyles.w600s16),
                      ],
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Total", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text("\$ ${cart.total}", style: AppStyles.w600s20),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Go To Checkout pressed")),
                          );
                        },
                        child: const Text("Go To Checkout", style: TextStyle(fontSize: 18)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class CartItemWidget extends StatefulWidget {
  final CartItem item;
  const CartItemWidget({super.key, required this.item});

  @override
  State<CartItemWidget> createState() => _CartItemWidgetState();
}

class _CartItemWidgetState extends State<CartItemWidget> {
  late int quantity;

  @override
  void initState() {
    super.initState();
    quantity = widget.item.quantity;
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CartCubit>();

    return Scaffold(
      body: Card(
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(widget.item.image, width: 70, height: 70, fit: BoxFit.cover),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.item.title, style: AppStyles.w600s16),
                    const SizedBox(height: 4),
                    Text("Size ${widget.item.size}", style: AppStyles.w400s14),
                    const SizedBox(height: 8),
                    Text("\$ ${widget.item.price}", style: AppStyles.w600s16),
                  ],
                ),
              ),
              Column(
                children: [
                  IconButton(
                    onPressed: () => cubit.deleteCartItem(widget.item.id),
                    icon: const Icon(Icons.delete, color: AppColors.grey),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () {
                          if (quantity > 1) {
                            setState(() => quantity--);
                            cubit.addProduct(widget.item.productId, 1, quantity: quantity);
                          }
                        },
                      ),
                      Text("$quantity", style: AppStyles.w600s16),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () {
                          setState(() => quantity++);
                          cubit.addProduct(widget.item.productId, 1, quantity: quantity);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
     bottomNavigationBar: CustomBottomNavBar(isActive: 3),
    );
  }
}
