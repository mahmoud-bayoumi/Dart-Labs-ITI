import 'package:flutter/material.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/presentation/auth/view/views/auth_back_app_bar.dart';
import 'package:eventer_app/presentation/auth/view/views/otp_code_fields.dart';
import 'package:eventer_app/widgets/app_button.dart';

/// Verification screen — OTP code entry.
class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});
  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  void _verify() => Navigator.pushReplacementNamed(context, AppRoutes.main);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const AuthBackAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.pagePadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Verification', style: AppTextStyles.h1),
            const SizedBox(height: 12),
            Text(
              'We have sent a verification code to\nyour email address.',
              style: AppTextStyles.bodySmall,
            ),
            const SizedBox(height: 40),
            OtpCodeFields(
              length: 4,
              onChanged: (_) {},
            ),
            const SizedBox(height: 40),
            AppButton(label: 'Verify', onPressed: _verify),
            const SizedBox(height: 24),
            Center(
              child: TextButton(
                onPressed: () {},
                child: RichText(
                  text: TextSpan(
                    text: "Didn't receive code?  ",
                    style: AppTextStyles.body,
                    children: [
                      TextSpan(
                        text: 'Resend',
                        style: AppTextStyles.body
                            .copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
