import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_svg.dart';
class FAQSearchBar extends StatelessWidget {
  const FAQSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.deviGrey,
      ),
      child: Row(
        children: [
          SvgPicture.asset(AppSvgs.search, width: 25, height: 25),
          const SizedBox(width: 8),
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search for questions...",
                border: InputBorder.none,
              ),
            ),
          ),
          SvgPicture.asset(AppSvgs.mic, width: 25, height: 25),
        ],
      ),
    );
  }
}