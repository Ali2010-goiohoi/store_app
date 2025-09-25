import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart'; // qo'shildi
import 'package:store_app_flutter/core/utils/app_colors.dart';
import '../../../core/utils/app_svg.dart';
import '../../../data/models/cart/cart_item_model.dart';
import '../../common/managers/cart_cubit.dart';
import '../../../core/router/routers.dart'; // route nomlari uchun

class CartItemCard extends StatelessWidget {
  final CartItemModel item;

  const CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.white),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              context.pushNamed(
                Routers.productDetail,
                extra: {"id": item.productId},
              );

            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                item.image,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text("Size ${item.size}",
                    style: TextStyle(color: AppColors.onGrey, fontSize: 18)),
                const SizedBox(height: 8),
                Text(
                  "\$${item.price.toStringAsFixed(2)}",
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 15),
                ),
              ],
            ),
          ),

          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.remove_circle_outline),
                onPressed: () {},
              ),
              Text(
                item.quantity.toString(),
                style: const TextStyle(fontSize: 16),
              ),
              IconButton(
                icon: const Icon(Icons.add_circle_outline),
                onPressed: () {},
              ),
              IconButton(
                icon: SvgPicture.asset(
                  AppSvgs.trash,
                  width: 22,
                  height: 22,
                  colorFilter:
                  const ColorFilter.mode(AppColors.error, BlendMode.srcIn),
                ),
                onPressed: () {
                  context.read<MyCartCubit>().removeItem(id: item.id);
                },
              ),
            ],
          )
        ],
      ),
    );
  }
}
