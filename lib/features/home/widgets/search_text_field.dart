import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_style.dart';
import '../../../core/utils/app_svg.dart';
import '../pages/search_page.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({
    super.key,
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: AppStyles.w500s16,
      cursorColor: AppColors.black,
      readOnly: true, // ❗️ Fokus olayotganda yozib bo‘lmaydi, faqat search page ochiladi
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
        constraints: BoxConstraints(
          minWidth: 281.w,
          maxWidth: 281.w,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColors.grey),
        ),
        hintText: "Search for clothes...",
        hintStyle: AppStyles.w400s16.copyWith(
          color: AppColors.black.withValues(alpha: 0.5),
        ),
        prefixIcon: IconButton(
          onPressed: () {},
          icon: SvgPicture.asset(AppSvgs.search),
        ),
        suffixIcon: IconButton(
          onPressed: () {},
          icon: SvgPicture.asset(AppSvgs.mic),
        ),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SearchPage()),
        );
      },
    );
  }
}
