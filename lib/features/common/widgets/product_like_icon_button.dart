import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_svg.dart';
import '../../saved/managers/saved_cubit.dart';
import '../managers/like_cubit.dart';

class ProductLikeIconButton extends StatefulWidget {
  final bool isLike;
  final int id;
  final BuildContext scaffoldContext; // <-- Bu yerga qo‘shdik

  const ProductLikeIconButton({
    super.key,
    required this.isLike,
    required this.id,
    required this.scaffoldContext, // <-- required
  });

  @override
  State<ProductLikeIconButton> createState() => _ProductLikeIconButtonState();
}

class _ProductLikeIconButtonState extends State<ProductLikeIconButton> {
  late bool isLike;

  @override
  void initState() {
    isLike = widget.isLike;
    super.initState();
  }

  void _updateLike(bool value, String message) {
    setState(() {
      isLike = value;
    });
    ScaffoldMessenger.of(widget.scaffoldContext).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        if (isLike) {
          context.read<LikeCubit>().unsaveLike(
            id: widget.id,
            onSuccess: () {
              context.read<SavedCubit>().fetchSavedProduct();
              _updateLike(false, "Removed from saved");
            },
          );
        } else {
          context.read<LikeCubit>().saveLike(
            id: widget.id,
            onSuccess: () {
              context.read<SavedCubit>().fetchSavedProduct();
              _updateLike(true, "Saved");
            },
          );
        }
      },
      icon: isLike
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
  }
}
