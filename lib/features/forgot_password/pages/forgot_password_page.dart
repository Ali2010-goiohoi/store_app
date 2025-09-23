import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/router/routers.dart';
import '../../../core/utils/app_style.dart';
import '../../../data/models/forgot_password_models/reset_password_email.dart';
import '../../common/widgets/app_bar_leading.dart';
import '../../common/widgets/custom_text_button.dart';
import '../../common/widgets/custom_text_field.dart';
import '../managers/forgot_password_cubit.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  bool emailValid = false;

  void _updateState(VoidCallback fn) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(fn);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarBack(
        onPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 14.h, 25.w, 44.h),
        child: Column(
          spacing: 24.h,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Forgot password",
                  style: AppStyles.w500s32,
                ),
                Text(
                  "Enter your email for the verification process. We will send 4 digits code to your email.",
                  style: AppStyles.w400s16,
                  maxLines: 2,
                ),
              ],
            ),
            Form(
              key: formKey,
              child: CustomTextField(
                controller: emailController,
                title: "Email",
                hint: "Forgot email",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    _updateState(() => emailValid = false);
                    return "Email should not be empty";
                  }
                  _updateState(() => emailValid = true);
                  return null;
                },
                success: emailValid,
              ),
            ),
            Spacer(),
            TextButtonPopular(
              title: "Send Code",
              onPressed: emailValid
                  ? () async {
                await context.read<ForgotPasswordCubit>().fetchForgotEmail(
                  passwordModel: ResetPasswordEmail(email: emailController.text),
                );
                context.push(Routers.enterDigitCode);
              }
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
