import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Four-box OTP entry with automatic focus advance.
///
/// Manages its own [TextEditingController]s and [FocusNode]s, calling
/// [onCompleted] once every box holds a single digit.
class OtpCodeFields extends StatefulWidget {
  const OtpCodeFields({
    super.key,
    this.length = 4,
    this.onChanged,
  });

  /// Number of OTP boxes to render.
  final int length;

  /// Called with the full code whenever it changes.
  final ValueChanged<String>? onChanged;

  @override
  State<OtpCodeFields> createState() => _OtpCodeFieldsState();
}

class _OtpCodeFieldsState extends State<OtpCodeFields> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers =
        List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onChanged(int index, String value) {
    if (value.isNotEmpty && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    }
    widget.onChanged?.call(_controllers.map((c) => c.text).join());
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        widget.length,
        (i) => SizedBox(
          width: 68,
          height: 68,
          child: TextFormField(
            controller: _controllers[i],
            focusNode: _focusNodes[i],
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            style: AppTextStyles.h1,
            decoration: InputDecoration(
              counterText: '',
              border: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(AppDimens.radiusInput),
                borderSide: const BorderSide(color: AppColors.borderLight),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(AppDimens.radiusInput),
                borderSide:
                    const BorderSide(color: AppColors.primary, width: 2),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(AppDimens.radiusInput),
                borderSide: const BorderSide(color: AppColors.borderLight),
              ),
            ),
            onChanged: (v) => _onChanged(i, v),
          ),
        ),
      ),
    );
  }
}
