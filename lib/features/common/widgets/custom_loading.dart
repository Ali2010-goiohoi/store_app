import 'package:flutter/cupertino.dart';
import '../../../core/utils/app_colors.dart';

class CustomLoading extends StatelessWidget {
  const CustomLoading({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CupertinoActivityIndicator(
        color: AppColors.black,
      ),
    );
  }
}
