import 'package:flutter/material.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/presentation/auth/view/views/auth_back_app_bar.dart';
import 'package:eventer_app/presentation/auth/viewmodel/auth_viewmodel.dart';
import 'package:eventer_app/widgets/app_button.dart';
import 'package:eventer_app/widgets/app_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  late final AuthViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = AuthViewModel();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    _vm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final ok = await _vm.signUp(_nameCtrl.text, _emailCtrl.text, _passCtrl.text);
    if (ok && mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.verification);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const AuthBackAppBar(),
      body: ListenableBuilder(
        listenable: _vm,
        builder: (context, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimens.pagePadding),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l10n.signUp, style: AppTextStyles.h1),
                  const SizedBox(height: 32),
                  AppTextField(
                    controller: _nameCtrl,
                    hint: context.l10n.fullName,
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    leadingIcon: const Icon(Icons.person_outline_rounded,
                        size: 20, color: AppColors.textSecondary),
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Enter your name' : null,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _emailCtrl,
                    hint: context.l10n.emailHint,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    leadingIcon: const Icon(Icons.email_outlined,
                        size: 20, color: AppColors.textSecondary),
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Enter email' : null,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _passCtrl,
                    hint: context.l10n.passwordHint,
                    obscureText: _vm.obscurePassword,
                    textInputAction: TextInputAction.next,
                    leadingIcon: const Icon(Icons.lock_outline_rounded,
                        size: 20, color: AppColors.textSecondary),
                    trailingIcon: GestureDetector(
                      onTap: _vm.togglePasswordVisibility,
                      child: Icon(
                        _vm.obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 20,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    validator: (v) => (v == null || v.length < 6)
                        ? 'Minimum 6 characters'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _confirmCtrl,
                    hint: context.l10n.confirmPassword,
                    obscureText: _vm.obscureConfirmPassword,
                    textInputAction: TextInputAction.done,
                    leadingIcon: const Icon(Icons.lock_outline_rounded,
                        size: 20, color: AppColors.textSecondary),
                    trailingIcon: GestureDetector(
                      onTap: _vm.toggleConfirmPasswordVisibility,
                      child: Icon(
                        _vm.obscureConfirmPassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 20,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    validator: (v) => v != _passCtrl.text
                        ? 'Passwords do not match'
                        : null,
                  ),
                  const SizedBox(height: 32),
                  AppButton(
                    label: context.l10n.signUp,
                    onPressed: _submit,
                    isLoading: _vm.isLoading,
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: RichText(
                        text: TextSpan(
                          text: '${context.l10n.alreadyHaveAccount}  ',
                          style: AppTextStyles.body,
                          children: [
                            TextSpan(
                              text: context.l10n.signIn,
                              style: AppTextStyles.body
                                  .copyWith(color: AppColors.primary),
                            ),
                            TextSpan(
                              text: '  ',
                              style: AppTextStyles.body,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
