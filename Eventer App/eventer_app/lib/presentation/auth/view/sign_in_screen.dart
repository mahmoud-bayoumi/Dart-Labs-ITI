import 'package:flutter/material.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/presentation/auth/view/views/event_hub_logo_small.dart';
import 'package:eventer_app/presentation/auth/view/views/google_icon.dart';
import 'package:eventer_app/presentation/auth/view/views/or_divider.dart';
import 'package:eventer_app/presentation/auth/view/views/social_button.dart';
import 'package:eventer_app/presentation/auth/viewmodel/auth_viewmodel.dart';
import 'package:eventer_app/widgets/app_button.dart';
import 'package:eventer_app/widgets/app_text_field.dart';

/// Sign In screen — pixel-matched to Figma.
/// - Gradient logo at top center
/// - Toggle switch for Remember Me
/// - Arrow icon in Sign In button
/// - Google / Facebook outlined buttons
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  late final AuthViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = AuthViewModel();
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _vm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final ok = await _vm.signIn(_emailCtrl.text, _passCtrl.text);
    if (ok && mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.main);
    }
  }

  @override
  Widget build(BuildContext context) {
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
          child: ListenableBuilder(
            listenable: _vm,
            builder: (context, _) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(AppDimens.pagePadding),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      // ── Logo ────────────────────────────────────────────
                      const Center(child: EventHubLogoSmall()),
                      const SizedBox(height: 32),
                      // ── "Sign in" heading ────────────────────────────────
                      Text('Sign in', style: AppTextStyles.h1.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      )),
                      const SizedBox(height: 28),
                      // ── Email field ──────────────────────────────────────
                      AppTextField(
                        controller: _emailCtrl,
                        hint: 'abc@email.com',
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        leadingIcon: const Icon(
                          Icons.email_outlined,
                          size: 20,
                          color: AppColors.textSecondary,
                        ),
                        validator: (v) =>
                            (v == null || v.isEmpty) ? 'Enter email' : null,
                      ),
                      const SizedBox(height: 16),
                      // ── Password field ───────────────────────────────────
                      AppTextField(
                        controller: _passCtrl,
                        hint: 'Your password',
                        obscureText: _vm.obscurePassword,
                        textInputAction: TextInputAction.done,
                        leadingIcon: const Icon(
                          Icons.lock_outline_rounded,
                          size: 20,
                          color: AppColors.textSecondary,
                        ),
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
                        validator: (v) =>
                            (v == null || v.isEmpty) ? 'Enter password' : null,
                      ),
                      const SizedBox(height: 12),
                      // ── Remember Me + Forgot Password ────────────────────
                      Row(
                        children: [
                          Switch(
                            value: _vm.rememberMe,
                            onChanged: (_) => _vm.toggleRememberMe(),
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
                              'Forgot Password?',
                              style: AppTextStyles.body
                                  .copyWith(color: AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      // ── Sign In button ───────────────────────────────────
                      AppButton(
                        label: 'SIGN IN',
                        onPressed: _submit,
                        isLoading: _vm.isLoading,
                        trailing: const Icon(Icons.arrow_forward_rounded,
                            color: AppColors.white),
                      ),
                      const SizedBox(height: 24),
                      // ── OR divider ───────────────────────────────────────
                      const OrDivider(),
                      const SizedBox(height: 16),
                      // ── Google button ────────────────────────────────────
                      SocialButton(
                        icon: const GoogleIcon(),
                        label: 'Login with Google',
                        onPressed: () {},
                      ),
                      const SizedBox(height: 12),
                      // ── Facebook button ──────────────────────────────────
                      SocialButton(
                        icon: const Icon(Icons.facebook_rounded,
                            color: Color(0xFF1877F2), size: 24),
                        label: 'Login with Facebook',
                        onPressed: () {},
                      ),
                      const SizedBox(height: 28),
                      // ── Sign up link ─────────────────────────────────────
                      Center(
                        child: GestureDetector(
                          onTap: () =>
                              Navigator.pushNamed(context, AppRoutes.signUp),
                          child: RichText(
                            text: TextSpan(
                              text: "Don't have an account?  ",
                              style: AppTextStyles.body,
                              children: [
                                TextSpan(
                                  text: 'Sign up',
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
              );
            },
          ),
        ),
      ),
    );
  }
}
