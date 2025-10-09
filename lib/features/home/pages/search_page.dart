import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_style.dart';
import '../../../core/utils/app_svg.dart';
import '../../../data/models/product_models/product_model.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_loading.dart';
import '../managers/search_cubit.dart';
import '../managers/search_state.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();

  void _onSearch(String query) {
    if (query.isNotEmpty) {
      context.read<SearchCubit>().search(query);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) => Scaffold(
        appBar: CustomAppBar(
          title: "Search",
          active: 2,
          onPressed: () => context.pop(),
        ),
        body: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.grey),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(AppSvgs.search, width: 20.w, height: 20.h),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: "Search products...",
                        ),
                        textInputAction: TextInputAction.search,
                        onSubmitted: _onSearch,
                      ),
                    ),
                    if (_controller.text.isNotEmpty)
                      GestureDetector(
                        onTap: () {
                          _controller.clear();
                          context.read<SearchCubit>().clearResults();
                          setState(() {});
                        },
                        child: Icon(Icons.close, color: AppColors.black, size: 20.sp),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),

              // Body
              Expanded(
                child: state.loading
                    ? const CustomLoading()
                    : state.products.isEmpty
                    ? Center(
                  child: Text(
                    state.query.isEmpty
                        ? "Search for products"
                        : "No results found",
                    style: AppStyles.w400s16,
                  ),
                )
                    : GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12.h,
                    crossAxisSpacing: 12.w,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: state.products.length,
                  itemBuilder: (context, index) {
                    final ProductModel product = state.products[index];
                    return GestureDetector(
                      onTap: () {
                        context.push("/product-detail", extra: product.id);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: AppColors.grey),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12.r),
                                topRight: Radius.circular(12.r),
                              ),
                              child: Image.network(
                                product.image,
                                height: 120.h,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppStyles.w500s14,
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    "\$${product.price}",
                                    style: AppStyles.w600s16,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
