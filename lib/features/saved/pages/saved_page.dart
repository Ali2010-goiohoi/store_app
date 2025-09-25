import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/app_svg.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_bottom_nav_bar.dart';
import '../../common/widgets/empty_state_widget.dart';
import '../../common/widgets/custom_loading.dart';
import '../managers/saved_cubit.dart';
import '../managers/saved_state.dart';
import '../widgets/product_card.dart';

class SavedPage extends StatelessWidget {
  const SavedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Saved Items",
        active: 2,
      ),
      body: BlocBuilder<SavedCubit, SavedState>(
        builder: (context, state) => state.loading
            ? CustomLoading()
            : state.savedProduct.isEmpty
            ? EmptyStateWidget(
                title1: "No Saved Items!",
                title2: "You don’t have any saved items. Go to home and add some.",
                svg: AppSvgs.heartDuotone,
              )
            : GridView.builder(
                padding: EdgeInsets.fromLTRB(24.w, 24.h, 25.w, 100.h),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 19.w,
                  mainAxisSpacing: 24.h,
                  mainAxisExtent: 172.h,
                ),
                itemCount: state.savedProduct.length,
                itemBuilder: (context, index) {
                  return ProductCard(
                    state: state.savedProduct[index],
                  );
                },
              ),
      ),
      bottomNavigationBar: CustomBottomNavBar(isActive: 2),
    );
  }
}
