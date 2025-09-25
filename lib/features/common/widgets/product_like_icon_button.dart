import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_svg.dart';
import '../../saved/managers/saved_cubit.dart';
import '../managers/like_cubit.dart';
import '../managers/like_state.dart';
class ProductLikeIconButton extends StatelessWidget {
  final bool isLike;
  final int id;
  final BuildContext scaffoldContext;

  const ProductLikeIconButton({
    super.key,
    required this.isLike,
    required this.id,
    required this.scaffoldContext,
  });

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(scaffoldContext).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LikeCubit, LikeState>(
      builder: (context, state) {
        final liked = state.likedProducts[id] ?? isLike;

        return IconButton(
          onPressed: () {
            if (liked) {
              context.read<LikeCubit>().unsaveLike(
                id: id,
                onSuccess: () {
                  context.read<SavedCubit>().fetchSavedProduct();
                  _showSnack(context, "Removed from saved");
                },
              );
            } else {
              context.read<LikeCubit>().saveLike(
                id: id,
                onSuccess: () {
                  context.read<SavedCubit>().fetchSavedProduct();
                  _showSnack(context, "Saved");
                },
              );
            }
          },
          icon: liked
              ? SvgPicture.asset(AppSvgs.heartFilled)
              : SvgPicture.asset(AppSvgs.heart),
          style: IconButton.styleFrom(
            backgroundColor: AppColors.white,
            fixedSize: Size(34.w, 34.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
        );
      },
    );
  }
}

