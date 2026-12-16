import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/checkout_payment_selector.dart';

class CheckoutPaymentSheet extends StatelessWidget {
  const CheckoutPaymentSheet({required this.methods, this.selectedMethodId, super.key});

  final List<Map<String, dynamic>> methods;
  final String? selectedMethodId;

  static Future<String?> show(
    BuildContext context, {
    required List<Map<String, dynamic>> methods,
    String? selectedMethodId,
  }) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.homeBg,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => CheckoutPaymentSheet(methods: methods, selectedMethodId: selectedMethodId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 10, 16, context.viewPadding.bottom + 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.homeSearchChipBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const Gap(14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.localized.checkoutPayment,
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
              ),
              BouncyButton(
                onTap: () => Navigator.of(context).pop(),
                child: const SizedBox(
                  width: 36,
                  height: 36,
                  child: Center(
                    child: Icon(Icons.close_rounded, color: AppColors.homeTextPrimary, size: 22),
                  ),
                ),
              ),
            ],
          ),
          const Gap(6),
          CheckoutPaymentSelector(
            methods: methods,
            selectedMethodId: selectedMethodId ?? '',
            showSectionTitle: false,
            onMethodSelected: (id) => Navigator.of(context).pop(id),
          ),
        ],
      ),
    );
  }
}
