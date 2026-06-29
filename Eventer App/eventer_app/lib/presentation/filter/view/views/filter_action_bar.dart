import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/widgets/app_button.dart';

/// RESET + APPLY action bar for the Filter bottom sheet.
///
/// Sticks to the bottom of the sheet above the system home bar.
/// - RESET (outlined) — calls [onReset]
/// - APPLY (filled primary, 2× width) — calls [onApply]
///
/// Used in [FilterScreen] — Figma node 704:8095.
class FilterActionBar extends StatelessWidget {
  const FilterActionBar({
    super.key,
    required this.onReset,
    required this.onApply,
  });

  final VoidCallback onReset;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(24, 12, 24, bottomInset + 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(color: AppColors.borderLight, width: 1),
        ),
      ),
      child: Row(
        children: [
          // ── RESET ─────────────────────────────────────────────────────
          Expanded(
            child: OutlinedButton(
              onPressed: onReset,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.borderLight),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppDimens.radiusInput),
                ),
                minimumSize: const Size(double.infinity, 56),
                foregroundColor: AppColors.textPrimary,
              ),
              child: Text(
                context.l10n.reset,
                style: AppTextStyles.button.copyWith(
                  color: AppColors.textPrimary,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // ── APPLY ─────────────────────────────────────────────────────
          Expanded(
            flex: 2,
            child: AppButton(
              label: context.l10n.apply,
              onPressed: onApply,
            ),
          ),
        ],
      ),
    );
  }
}
