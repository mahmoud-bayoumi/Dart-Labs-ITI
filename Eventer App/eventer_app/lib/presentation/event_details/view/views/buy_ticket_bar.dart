import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/widgets/app_button.dart';
import 'package:flutter/material.dart';

/// Bottom-anchored bar with the "BUY TICKET $<price>" button.
class BuyTicketBar extends StatelessWidget {
  const BuyTicketBar({
    super.key,
    required this.price,
    required this.bottomPadding,
  });

  final double price;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimens.pagePadding,
        12,
        AppDimens.pagePadding,
        bottomPadding + 12,
      ),
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: AppButton(
        label: 'BUY TICKET \$${price.toStringAsFixed(0)}',
        onPressed: () {},
        trailing:
            const Icon(Icons.arrow_forward_rounded, color: AppColors.white),
      ),
    );
  }
}
