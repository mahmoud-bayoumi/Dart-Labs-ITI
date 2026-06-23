import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_text_styles.dart';

/// Custom top bar that departs from the default [AppBar] to match
/// the EventHub design: centred title, icon buttons on both sides,
/// and transparent or white background variants.
///
/// Use [leading] for back/menu icons and [actions] for right-side icons.
class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.backgroundColor = AppColors.white,
    this.foregroundColor = AppColors.textPrimary,
    this.transparent = false,
    this.centerTitle = true,
  });

  final String? title;
  final Widget? leading;
  final List<Widget>? actions;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool transparent;
  final bool centerTitle;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor:
          transparent ? Colors.transparent : backgroundColor,
      elevation: 0,
      systemOverlayStyle: transparent
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      centerTitle: centerTitle,
      leading: leading,
      actions: actions,
      title: title != null
          ? Text(
              title!,
              style: AppTextStyles.h2.copyWith(color: foregroundColor),
            )
          : null,
      iconTheme: IconThemeData(color: foregroundColor),
    );
  }
}
