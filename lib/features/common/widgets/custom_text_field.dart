import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_style.dart';
import '../../../core/utils/app_svg.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    required this.title,
    required this.hint,
    this.maxLine = 1,
    required this.validator,
    this.success = false,
  });

  final TextEditingController controller;
  final String title, hint;
  final int maxLine;
  final String? Function(String?) validator;
  final bool success;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppStyles.w500s16.copyWith(height: 0.3),
        ),
        TextFormField(
          validator: validator,
          autovalidateMode: AutovalidateMode.always,
          controller: controller,
          style: AppStyles.w500s16,
          maxLines: maxLine,
          cursorColor: AppColors.black,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
            constraints: BoxConstraints(
              minWidth: 341.w,
              maxWidth: 341.w,
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: AppColors.error),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: AppColors.grey),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: AppColors.error),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: success ? AppColors.succes : AppColors.black),
            ),
            hintText: hint,
            hintStyle: AppStyles.w400s16.copyWith(color: AppColors.black.withValues(alpha: 0.5)),
            suffixIcon: IconButton(
              onPressed: () {
                
              },
              icon: success
                  ? SvgPicture.asset(AppSvgs.correct)
                  : SvgPicture.asset(AppSvgs.warningCircle),
            ),
          ),
        ),
      ],
    );
  }
}
