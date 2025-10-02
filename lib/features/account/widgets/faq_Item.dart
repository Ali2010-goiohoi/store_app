
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_svg.dart';

class FAQItem extends StatelessWidget {
  final Map<String, String> faq;
  final bool isFirst;
  final bool isExpanded;
  final ValueChanged<bool>? onExpand;

  const FAQItem({
    super.key,
    required this.faq,
    required this.isFirst,
    required this.isExpanded,
    this.onExpand,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.deviGrey, width: 1),
        color: Colors.white,
      ),
      child: isFirst
          ? ExpansionTile(
        initiallyExpanded: isExpanded,
        onExpansionChanged: onExpand,
        trailing: SvgPicture.asset(
          isExpanded ? AppSvgs.tepa : AppSvgs.chevron,
          width: 18,
          height: 18,
        ),
        title: Text(
          faq["question"]!,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        children: [
          if (faq["answer"] != null)
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                faq["answer"]!,
                style: const TextStyle(fontSize: 14),
              ),
            ),
        ],
      )
          : ListTile(
        trailing: SvgPicture.asset(
          AppSvgs.chevron,
          width: 18,
          height: 18,
        ),
        title: Text(
          faq["question"]!,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
