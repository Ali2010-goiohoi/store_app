import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/routers.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_style.dart';
import '../../../data/models/product_models/product_model.dart';
import '../../common/widgets/product_like_icon_button.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.state,
  });

  final ProductModel state;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(
          Routers.productDetail,
          extra: {
            "id": state.id,
          },
        );
      },
      child: SizedBox(
        width: 161.w,
        height: 172.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 161.w,
              height: 122.h,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(
                      10.r,
                    ),
                    child: CachedNetworkImage(
                      imageUrl: state.image,
                      width: 161.w,
                      height: 122.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 12.h,
                    left: 115.w,
                    child: ProductLikeIconButton(
                      isLike: state.isLiked,
                      id: state.id, scaffoldContext: context,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              state.title,
              style: AppStyles.w600s16,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              "\$ ${state.price}",
              style: AppStyles.w500s12.copyWith(
                color: AppColors.greyBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
