import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/presentation/auth/cubit/auth_cubit.dart';
import 'package:eventer_app/presentation/auth/view/views/event_hub_logo_small.dart';
import 'package:eventer_app/presentation/auth/view/views/google_icon.dart';
import 'package:eventer_app/presentation/auth/view/views/or_divider.dart';
import 'package:eventer_app/presentation/auth/view/views/social_button.dart';
import 'package:eventer_app/widgets/app_button.dart';
import 'package:eventer_app/widgets/app_text_field.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit()..loadRememberedCredentials(),
      child: const _SignInBody(),
    );
  }
}

class _SignInBody extends StatefulWidget {
  const _SignInBody();

  @override
  State<_SignInBody> createState() => _SignInBodyState();
}

class _SignInBodyState extends State<_SignInBody> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _preFilled = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AuthCubit>().signIn(_emailCtrl.text.trim(), _passCtrl.text);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        // Pre-fill remembered credentials once
        if (!_preFilled &&
            state.prefillEmail != null &&
            state.prefillEmail!.isNotEmpty) {
          _emailCtrl.text = state.prefillEmail!;
          _passCtrl.text = state.prefillPassword ?? '';
          _preFilled = true;
        }

        if (state.isSuccess) {
          Navigator.pushReplacementNamed(context, AppRoutes.main);
        }
        if (state.isFailure && state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!)),
          );
          context.read<AuthCubit>().reset();
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF5F5FF),
          body: Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-0.5, -0.7),
                radius: 0.65,
                colors: [Color(0xFFDDDDFF), Color(0xFFF5F5FF)],
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppDimens.pagePadding),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      const Center(child: EventHubLogoSmall()),
                      const SizedBox(height: 32),
                      Text(
                        context.l10n.signIn,
                        style: AppTextStyles.h1.copyWith(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 28),
                      AppTextField(
                        controller: _emailCtrl,
                        hint: 'abc@email.com',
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
                        hint: 'Your password',
                        obscureText: state.obscurePassword,
                        textInputAction: TextInputAction.done,
                        leadingIcon: const Icon(Icons.lock_outline_rounded,
                            size: 20, color: AppColors.textSecondary),
                        trailingIcon: GestureDetector(
                          onTap: () => context
                              .read<AuthCubit>()
                              .togglePasswordVisibility(),
                          child: Icon(
                            state.obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 20,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        validator: (v) =>
                            (v == null || v.isEmpty) ? 'Enter password' : null,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Switch(
                            value: state.rememberMe,
                            onChanged: (_) =>
                                context.read<AuthCubit>().toggleRememberMe(),
                            activeThumbColor: AppColors.primary,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                          const SizedBox(width: 8),
                          Text('Remember Me', style: AppTextStyles.body),
                          const Spacer(),
                          GestureDetector(
                            onTap: () => Navigator.pushNamed(
                                context, AppRoutes.resetPassword),
                            child: Text(
                              context.l10n.forgotPassword,
                              style: AppTextStyles.body
                                  .copyWith(color: AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      AppButton(
                        label: context.l10n.signIn.toUpperCase(),
                        onPressed: () => _submit(context),
                        isLoading: state.isLoading,
                        trailing: const Icon(Icons.arrow_forward_rounded,
                            color: AppColors.white),
                      ),
                      const SizedBox(height: 24),
                      const OrDivider(),
                      const SizedBox(height: 16),
                      SocialButton(
                        icon: const GoogleIcon(),
                        label: 'Login with Google',
                        onPressed: () {},
                      ),
                      const SizedBox(height: 12),
                      SocialButton(
                        icon: const Icon(Icons.facebook_rounded,
                            color: Color(0xFF1877F2), size: 24),
                        label: 'Login with Facebook',
                        onPressed: () {},
                      ),
                      const SizedBox(height: 28),
                      Center(
                        child: GestureDetector(
                          onTap: () =>
                              Navigator.pushNamed(context, AppRoutes.signUp),
                          child: RichText(
                            text: TextSpan(
                              text: '${context.l10n.dontHaveAccount}  ',
                              style: AppTextStyles.body,
                              children: [
                                TextSpan(
                                  text: context.l10n.signUp,
                                  style: AppTextStyles.body
                                      .copyWith(color: AppColors.primary),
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
              ),
            ),
          ),
        );
      },
    );
  }
}
