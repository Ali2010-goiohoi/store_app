import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_style.dart';
import '../../../core/utils/app_svg.dart';

class CustomPasswordField extends StatefulWidget {
  const CustomPasswordField({
    super.key,
    required this.controller,
    required this.title,
    required this.hint,
    required this.validator,
    this.success = false,
  });

  final TextEditingController controller;
  final String title, hint;
  final String? Function(String?) validator;
  final bool success;

  @override
  State<CustomPasswordField> createState() => _CustomPasswordFieldState();
}

class _CustomPasswordFieldState extends State<CustomPasswordField> {
  bool pass = false;

  @override
  Widget build(BuildContext _context) {
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: AppStyles.w500s16.copyWith(height: 0.3),
        ),
        TextFormField(
          validator: widget.validator,
          autovalidateMode: AutovalidateMode.always,
          obscureText: pass,
          style: AppStyles.w500s16,
          controller: widget.controller,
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
              borderSide: BorderSide(color: widget.success ? AppColors.succes : AppColors.black),
            ),
            hintText: widget.hint,
            hintStyle: AppStyles.w400s16.copyWith(color: AppColors.black.withValues(alpha: 0.5)),
            suffixIcon: IconButton(
              onPressed: () {
                pass = !pass;
                setState(() {});
              },
              icon: widget.success
                  ? pass
                        ? SvgPicture.asset(AppSvgs.eye)
                        : SvgPicture.asset(AppSvgs.eyeOff)
                  : SvgPicture.asset(AppSvgs.warningCircle),
            ),
          ),
        ),
      ],
    );
  }
}
