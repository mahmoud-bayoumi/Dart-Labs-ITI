import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

/// Minimal transparent app bar with a back arrow used by the secondary
/// auth screens (Sign Up, Reset Password, Verification).
class AuthBackAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AuthBackAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded,
            color: AppColors.textPrimary, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
