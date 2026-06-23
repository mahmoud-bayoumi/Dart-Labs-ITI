import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

/// Centred loading spinner. Used by screens while awaiting async data.
/// Pass [color] to override the default primary colour.
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(
          color ?? AppColors.primary,
        ),
      ),
    );
  }
}
