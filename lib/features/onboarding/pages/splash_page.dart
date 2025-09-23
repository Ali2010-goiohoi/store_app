import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routers.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_svg.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({
    super.key,
  });

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  final tween = Tween<double>(begin: 0, end: 134);
  final alignmentTween =
  AlignmentTween(begin: Alignment.topRight, end: Alignment.center);

  late AnimationController controller;
  late Animation<double> fadeAnim;
  late Animation<double> scaleAnim;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // fade va scale animatsiyalar
    fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeIn),
    );
    scaleAnim = Tween<double>(begin: 0.5, end: 1).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOutBack),
    );

    final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
    secureStorage.read(key: "token").then(
          (value) {
        controller.forward();
        Future.delayed(const Duration(seconds: 4), () {
          if (value != null) {
            context.go(Routers.home);
          } else {
            context.go(Routers.onboarding);
          }
        });
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Image.asset(
              "assets/image/splash_image.png",
              width: double.infinity,
              height: 627.h,
              fit: BoxFit.cover,
            ),
          ),
          AnimatedBuilder(
            animation: controller,
            builder: (context, child) {
              return Align(
                alignment: alignmentTween.evaluate(controller),
                child: Opacity(
                  opacity: fadeAnim.value,
                  child: Transform.scale(
                    scale: scaleAnim.value,
                    child: AnimatedRotation(
                      duration: Duration.zero,
                      turns: controller.value * 1,
                      child: SvgPicture.asset(
                        AppSvgs.splash,
                        width: tween.evaluate(controller).w,
                        height: tween.evaluate(controller).h,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
