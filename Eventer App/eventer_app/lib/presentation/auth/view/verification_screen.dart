import 'package:flutter/material.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/core/utils/storage_service.dart';
import 'package:eventer_app/presentation/auth/view/views/auth_back_app_bar.dart';
import 'package:eventer_app/presentation/auth/view/views/otp_code_fields.dart';
import 'package:eventer_app/widgets/app_button.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});
  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  Future<void> _verify() async {
    await StorageService.instance.setLoggedIn(true);
    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.main);
    }
  }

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
            Text(context.l10n.verification, style: AppTextStyles.h1),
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
            AppButton(label: context.l10n.verifyCode, onPressed: _verify),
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
                        text: context.l10n.resendCode,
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
