import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';

class CheckoutBottomBar extends StatelessWidget {
  const CheckoutBottomBar({
    required this.total,
    required this.currency,
    required this.isSubmitting,
    required this.onPayTap,
    this.isEnabled = true,
    this.validationMessage,
    super.key,
  });

  final num total;
  final String currency;
  final bool isSubmitting;
  final bool isEnabled;
  final String? validationMessage;
  final VoidCallback onPayTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final hasNotice = validationMessage != null && validationMessage!.isNotEmpty;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.homeBg,
        border: Border(top: BorderSide(color: AppColors.profileDivider)),
      ),
      padding: EdgeInsets.fromLTRB(16, 12, 16, context.viewPadding.bottom + 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasNotice) ...[
            Row(
              children: [
                const Icon(Icons.info_outline_rounded, size: 16, color: AppColors.saleAccent),
                const Gap(8),
                Expanded(
                  child: Text(
                    validationMessage!,
                    style: const TextStyle(
                      color: AppColors.saleAccent,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            const Gap(12),
          ],
          Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.cartTotal,
                      style: const TextStyle(
                        color: AppColors.homeActionLink,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      '${total.thousandFormat()} $currency',
                      style: const TextStyle(
                        color: AppColors.homeTextPrimary,
                        fontSize: 21,
                        fontWeight: FontWeight.w500,
                        height: 1.15,
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(16),
              BouncyButton(
                onTap: () {
                  if (!isEnabled || isSubmitting) return;
                  HapticFeedback.mediumImpact();
                  onPayTap();
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  height: 52,
                  constraints: const BoxConstraints(minWidth: 146),
                  padding: const EdgeInsets.symmetric(horizontal: 34),
                  decoration: BoxDecoration(
                    color: isEnabled ? AppColors.black : const Color(0xFFE0DDD8),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  alignment: Alignment.center,
                  child: isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : Text(
                          l10n.checkoutPayButton,
                          style: TextStyle(
                            color: isEnabled ? Colors.white : AppColors.homeTextSecondary,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
