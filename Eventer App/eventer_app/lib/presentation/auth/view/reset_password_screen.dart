import 'package:flutter/material.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/presentation/auth/view/views/auth_back_app_bar.dart';
import 'package:eventer_app/widgets/app_button.dart';
import 'package:eventer_app/widgets/app_text_field.dart';

/// Reset Password screen.
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});
  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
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
            Text(context.l10n.resetPassword, style: AppTextStyles.h1),
            const SizedBox(height: 12),
            Text(
              'Enter your email address and we will\nsend you a reset link.',
              style: AppTextStyles.bodySmall,
            ),
            const SizedBox(height: 32),
            AppTextField(
              controller: _ctrl,
              hint: context.l10n.emailHint,
              keyboardType: TextInputType.emailAddress,
              leadingIcon: const Icon(Icons.email_outlined,
                  size: 20, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 32),
            AppButton(
              label: context.l10n.sendCode,
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.verification),
            ),
          ],
        ),
      ),
    );
  }
}
