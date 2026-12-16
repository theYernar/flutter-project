import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';
import 'package:sartoria/src/feature/product/ui/widgets/product_size_selector.dart';

class ProductSummarySection extends StatelessWidget {
  const ProductSummarySection({
    required this.data,
    required this.selectedColorId,
    required this.selectedSize,
    required this.onColorSelected,
    required this.onSizeSelected,
    required this.onSizeGuideTap,
    required this.onTryAiTap,
    super.key,
  });

  final Map<String, dynamic> data;
  final String selectedColorId;
  final String selectedSize;
  final ValueChanged<String> onColorSelected;
  final ValueChanged<String> onSizeSelected;
  final VoidCallback onSizeGuideTap;
  final VoidCallback onTryAiTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final collection = '${data['collection'] ?? ''}';
    final sku = '${data['sku'] ?? ''}';
    final title = '${data['title'] ?? ''}';
    final price = data['price'] as num? ?? 0;
    final currency = '${data['currency'] ?? '₸'}';
    final deliveryShort = '${data['delivery_short'] ?? ''}';

    final colors = (data['colors'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final sizes = (data['sizes'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();

    final activeColor = colors.firstWhere(
      (c) => c['id'] == selectedColorId,
      orElse: () => colors.isNotEmpty ? colors.first : const <String, dynamic>{},
    );
    final activeColorName = '${activeColor['name'] ?? ''}';

    final outOfStockSizes = sizes
        .where((s) => s['in_stock'] == false)
        .map((s) => '${s['label'] ?? ''}')
        .where((label) => label.isNotEmpty)
        .toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                collection,
                style: const TextStyle(
                  color: AppColors.homeActionLink,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                sku,
                style: const TextStyle(
                  color: AppColors.homeTextSecondary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const Gap(6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 24,
                    fontWeight: FontWeight.w300,
                    height: 1.18,
                  ),
                ),
              ),
              const Gap(12),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  '${price.thousandFormat()} $currency',
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          if (colors.isNotEmpty) ...[
            const Gap(12),
            Row(
              children: [
                Text(
                  l10n.productColorLabel(activeColorName),
                  style: const TextStyle(
                    color: AppColors.homeActionLink,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const Gap(10),
                for (var i = 0; i < colors.length; i++) ...[
                  if (i > 0) const Gap(6),
                  _InlineColorDot(
                    color: Color(colors[i]['color'] as int? ?? 0xFF8E8C8A),
                    isSelected: colors[i]['id'] == selectedColorId,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      final id = colors[i]['id'] as String?;
                      if (id != null) onColorSelected(id);
                    },
                  ),
                ],
              ],
            ),
          ],
          const Gap(14),
          ProductSizeSelector(
            sizes: sizes,
            selectedSize: selectedSize,
            onSizeSelected: onSizeSelected,
          ),
          const Gap(14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BouncyButton(
                onTap: onSizeGuideTap,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.straighten_rounded, size: 17, color: AppColors.homeActionLink),
                    const Gap(6),
                    Text(
                      l10n.productSizeGuide,
                      style: const TextStyle(
                        color: AppColors.homeActionLink,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w400,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.homeActionLink,
                      ),
                    ),
                  ],
                ),
              ),
              if (outOfStockSizes.isNotEmpty)
                Text(
                  l10n.productOutOfStockSize(outOfStockSizes.join(', ')),
                  style: const TextStyle(
                    color: AppColors.homeTextSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
            ],
          ),
          const Gap(14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BouncyButton(
                onTap: onTryAiTap,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.auto_awesome_outlined,
                      size: 17,
                      color: AppColors.homeActionLink,
                    ),
                    const Gap(6),
                    Text(
                      l10n.productTryWithAi,
                      style: const TextStyle(
                        color: AppColors.homeActionLink,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w400,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.homeActionLink,
                      ),
                    ),
                  ],
                ),
              ),
              if (deliveryShort.isNotEmpty)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.local_shipping_outlined,
                      size: 16,
                      color: AppColors.homeTextSecondary,
                    ),
                    const Gap(6),
                    Text(
                      deliveryShort,
                      style: const TextStyle(
                        color: AppColors.homeTextSecondary,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InlineColorDot extends StatelessWidget {
  const _InlineColorDot({required this.color, required this.isSelected, required this.onTap});

  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 24,
        height: 24,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: isSelected ? AppColors.black : Colors.transparent, width: 1.4),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      ),
    );
  }
}
