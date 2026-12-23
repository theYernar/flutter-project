import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class AuthOtpInput extends StatelessWidget {
  const AuthOtpInput({
    required this.controller,
    this.hasError = false,
    this.length = 4,
    this.autofocus = true,
    this.onChanged,
    this.onCompleted,
    super.key,
  });

  final TextEditingController controller;
  final bool hasError;
  final int length;
  final bool autofocus;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = AppGaps.md;
        final availableWidth = constraints.maxWidth - (gap * (length - 1));
        final boxWidth = (availableWidth / length).clamp(52.0, 68.0);
        final boxHeight = (boxWidth * 1.1).clamp(60.0, 74.0);
        final radius = BorderRadius.circular(AppRadius.input);
        final digitStyle = AppTextStyles.fs26w400.copyWith(color: AppColors.black, height: 1.0);

        final defaultTheme = PinTheme(
          width: boxWidth,
          height: boxHeight,
          textStyle: digitStyle,
          decoration: BoxDecoration(
            color: AppColors.homeBg,
            borderRadius: radius,
            border: Border.all(color: AppColors.authInputBorder),
          ),
        );

        final focusedTheme = defaultTheme.copyWith(
          decoration: BoxDecoration(
            color: AppColors.homeBg,
            borderRadius: radius,
            border: Border.all(color: AppColors.black, width: 1.4),
          ),
        );

        final errorTheme = defaultTheme.copyWith(
          decoration: BoxDecoration(
            color: AppColors.homeBg,
            borderRadius: radius,
            border: Border.all(color: AppColors.saleAccent, width: 1.5),
          ),
        );

        return Align(
          alignment: Alignment.centerLeft,
          child: Pinput(
            length: length,
            controller: controller,
            autofocus: autofocus,
            forceErrorState: hasError,
            defaultPinTheme: defaultTheme,
            focusedPinTheme: hasError ? errorTheme : focusedTheme,
            submittedPinTheme: hasError ? errorTheme : defaultTheme,
            errorPinTheme: errorTheme,
            separatorBuilder: (_) => const SizedBox(width: gap),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            cursor: Container(width: 1.5, height: 26, color: AppColors.black),
            onChanged: onChanged,
            onCompleted: onCompleted,
          ),
        );
      },
    );
  }
}
