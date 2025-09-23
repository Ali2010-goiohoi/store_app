import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/routers.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_style.dart';
import '../../../core/utils/app_svg.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({
    super.key,
    required this.isActive,
  });

  final int isActive;

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  late int _currentIndex;

  final List<String> _routes = [
    Routers.home,
    Routers.home,
    Routers.saved,
    Routers.cart,
    Routers.account,
  ];

  @override
  void initState() {
    _currentIndex = widget.isActive;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(
            color: AppColors.grey,
            width: 1,
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          context.go(_routes[index]);
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.black,
        unselectedItemColor: AppColors.greyDark,
        selectedLabelStyle: AppStyles.w500s12,
        unselectedLabelStyle: AppStyles.w500s12,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppSvgs.home,
              colorFilter: ColorFilter.mode(
                _currentIndex == 0 ? AppColors.black : AppColors.grey,
                BlendMode.modulate,
              ),
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppSvgs.search,
              colorFilter: ColorFilter.mode(
                _currentIndex == 1 ? AppColors.black : AppColors.grey,
                BlendMode.modulate,
              ),
            ),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppSvgs.heart,
              colorFilter: ColorFilter.mode(
                _currentIndex == 2 ? AppColors.black : AppColors.grey,
                BlendMode.modulate,
              ),
            ),
            label: "Saved",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppSvgs.cart,
              colorFilter: ColorFilter.mode(
                _currentIndex == 3 ? AppColors.black : AppColors.grey,
                BlendMode.modulate,
              ),
            ),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppSvgs.user,
              colorFilter: ColorFilter.mode(
                _currentIndex == 4 ? AppColors.black : AppColors.grey,
                BlendMode.modulate,
              ),
            ),
            label: "Account",
          ),
        ],
      ),
    );
  }
}
