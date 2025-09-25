import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_style.dart';
import '../../../core/utils/app_svg.dart';
import '../../common/managers/cart_cubit.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/product_like_icon_button.dart';
import '../../common/widgets/custom_text_icon_button.dart';
import '../../common/widgets/custom_loading.dart';
import '../managers/product_detail_cubit.dart';
import '../managers/product_detail_state.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  String _selectedFilter = "Most Relevant";

  final List<String> _filters = [
    "Most Relevant",
    "Newest",
    "Oldest",
    "Highest Rating",
    "Lowest Rating",
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductDetailCubit, ProductDetailState>(
      builder: (context, state) => Scaffold(
        extendBody: true,
        appBar: CustomAppBar(
          title: "Details",
          active: 1,
          onPressed: () {
            context.pop();
          },
        ),
        body: state.loading
            ? const CustomLoading()
            : SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(24.w, 10.h, 25.w, 125.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12.h,
                    children: [
                      SizedBox(
                        width: 341.w,
                        height: 368.5.h,
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10.r),
                              child: Image.network(
                                state.detail.productImages.first.image,
                                width: 341.w,
                                height: 368.5.h,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 16.h,
                              left: 277.w,
                              child: ProductLikeIconButton(
                                isLike: state.detail.isLiked,
                                id: state.detail.id, scaffoldContext: context,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(state.detail.title, style: AppStyles.w600s25),
                      Row(
                        children: [
                          SvgPicture.asset(AppSvgs.star),
                          SizedBox(width: 4.w),
                          Text("${state.detail.rating.toStringAsFixed(1)}/5", style: AppStyles.w500s16),
                          SizedBox(width: 6.w),
                          Text("(${state.detail.reviewsCount} reviews)", style: AppStyles.w400s16),
                        ],
                      ),
                      Text(state.detail.description, style: AppStyles.w400s16),
                      Text("Choose size", style: AppStyles.w600s20),
                      Row(
                        children: List.generate(state.detail.productSizes.length, (index) {
                          return Container(
                            margin: EdgeInsets.only(right: 10.w),
                            width: 50.w,
                            height: 50.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              border: Border.all(color: AppColors.grey),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              state.detail.productSizes[index].title,
                              style: AppStyles.w500s20,
                            ),
                          );
                        }),
                      ),
                      Row(
                        children: [
                          Text(state.detail.rating.toStringAsFixed(1), style: AppStyles.w600s64),
                          SizedBox(width: 18.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                spacing: 9.w,
                                children: List.generate(5, (index) {
                                  return index < state.detail.rating.floor()
                                      ? SvgPicture.asset(AppSvgs.star)
                                      : SizedBox(
                                          width: 19.w,
                                          height: 19.h,
                                          child: SvgPicture.asset(AppSvgs.starBloon),
                                        );
                                }),
                              ),
                              Text("${state.detail.reviewsCount} Ratings", style: AppStyles.w400s16),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${state.reviews.length} Reviews", style: AppStyles.w600s16),
                          DropdownButton<String>(
                            value: _selectedFilter,
                            underline: const SizedBox(),
                            icon: SvgPicture.asset(AppSvgs.chevron),
                            style: AppStyles.w500s12,
                            items: _filters.map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                            onChanged: (newValue) {
                              setState(() {
                                _selectedFilter = newValue!;
                              });
                            },
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          ...List.generate(state.reviews.length, (index) {
                            final review = state.reviews[index];
                            return Column(
                              spacing: 6.h,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  spacing: 6.w,
                                  children: List.generate(5, (i) {
                                    return i < review.rating
                                        ? SizedBox(
                                            width: 17.w,
                                            height: 15.5.h,
                                            child: SvgPicture.asset(AppSvgs.star),
                                          )
                                        : SizedBox(
                                            width: 17.w,
                                            height: 15.5.h,
                                            child: SvgPicture.asset(AppSvgs.starBloon),
                                          );
                                  }),
                                ),
                                Text(
                                  review.comment,
                                  style: AppStyles.w400s14,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Row(
                                  spacing: 8.w,
                                  children: [
                                    Text(review.userFullName, style: const TextStyle(fontWeight: FontWeight.bold)),
                                    Text(
                                      "• ${DateFormat('d MMM, HH:mm').format(DateTime.parse(review.created))}",
                                      style: AppStyles.w400s14,
                                    ),
                                  ],
                                ),
                                const Divider(
                                  color: AppColors.grey,
                                ),
                              ],
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
        bottomNavigationBar: Container(
          width: double.infinity,
          height: 105.h,
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border(top: BorderSide(color: AppColors.grey)),
          ),
          padding: EdgeInsets.fromLTRB(24.w, 20.h, 25.w, 31.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Price", style: AppStyles.w400s16),
                  Text("\$ ${state.detail.price}", style: AppStyles.w600s25),
                ],
              ),
              CustomTextIconButton(
                icon: AppSvgs.bag,
                title: "Add to Cart",
                width: 240,
                height: 54,
                onPressed: () async {
                  // Misol uchun birinchi size id sini olamiz
                  final selectedSizeId = state.detail.productSizes.first.id;

                  // MyCartCubit orqali item qo'shish
                  final cartCubit = context.read<MyCartCubit>();
                  await cartCubit.addItem(
                    productId: state.detail.id,
                    sizeId: selectedSizeId,
                  );

                  // SnackBar bilan bildirish
                  final error = cartCubit.state.errorMessage;
                  if (error != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Error: $error")),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Added to cart")),
                    );
                  }
                },
              ),



            ],
          ),
        ),
      ),
    );
  }
}
