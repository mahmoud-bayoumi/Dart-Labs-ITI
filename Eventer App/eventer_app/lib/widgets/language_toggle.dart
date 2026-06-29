import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_locale_notifier.dart';


/// Animated language-toggle pill — switches between English and Arabic.
///
/// Drop it anywhere you need a locale switch control.
/// It reads from and writes to [AppLocaleNotifier.instance].
///
/// ```dart
/// const LanguageToggle()
/// ```
class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final isAr = AppLocaleNotifier.instance.isArabic;
    return GestureDetector(
      onTap: AppLocaleNotifier.instance.toggle,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(AppDimens.radiusPill),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LangOption(
              label: 'EN',
              isActive: !isAr,
            ),
            const SizedBox(width: 4),
            _LangOption(
              label: 'AR',
              isActive: isAr,
            ),
          ],
        ),
      ),
    );
  }
}

class _LangOption extends StatelessWidget {
  const _LangOption({required this.label, required this.isActive});

  final String label;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(AppDimens.radiusPill),
      ),
      child: Text(
        label,
        style: AppTextStyles.body.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: isActive ? AppColors.white : AppColors.textSecondary,
        ),
      ),
    );
  }
}
