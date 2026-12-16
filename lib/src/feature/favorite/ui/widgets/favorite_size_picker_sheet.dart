import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';
import 'package:sartoria/src/feature/product/ui/widgets/product_size_selector.dart';

class FavoriteSizePickerSheet extends StatefulWidget {
  const FavoriteSizePickerSheet({required this.item, super.key});

  final Map<String, dynamic> item;

  static Future<String?> show(BuildContext context, {required Map<String, dynamic> item}) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.homeBg,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => FavoriteSizePickerSheet(item: item),
    );
  }

  @override
  State<FavoriteSizePickerSheet> createState() => _FavoriteSizePickerSheetState();
}

class _FavoriteSizePickerSheetState extends State<FavoriteSizePickerSheet> {
  late final List<Map<String, dynamic>> _sizes;
  late String _selectedSize;

  @override
  void initState() {
    super.initState();
    _sizes = (widget.item['sizes'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final currentSize = '${widget.item['size'] ?? ''}';
    final initial = _sizes.firstWhere(
      (s) => s['label'] == currentSize && s['in_stock'] != false,
      orElse: () => _sizes.firstWhere(
        (s) => s['label'] == 'S' && s['in_stock'] != false,
        orElse: () =>
            _sizes.firstWhere((s) => s['in_stock'] != false, orElse: () => const {'label': 'S'}),
      ),
    );
    _selectedSize = '${initial['label'] ?? 'S'}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final imageUrl = '${widget.item['image_url'] ?? ''}';
    final title = '${widget.item['title'] ?? ''}';
    final colorName = '${widget.item['color_name'] ?? ''}';
    final price = (widget.item['sale_price'] ?? widget.item['price']) as num? ?? 0;
    final currency = '${widget.item['currency'] ?? '₸'}';

    final outOfStock = _sizes
        .where((s) => s['in_stock'] == false)
        .map((s) => '${s['label'] ?? ''}')
        .where((s) => s.isNotEmpty)
        .toList();

    return Padding(
      padding: EdgeInsets.only(bottom: context.viewPadding.bottom + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(10),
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.favoriteChooseSize,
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
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                AppMediaImage(
                  imageUrl: imageUrl,
                  width: 64,
                  height: 78,
                  borderRadius: BorderRadius.circular(12),
                  alignment: Alignment.topCenter,
                ),
                const Gap(14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.homeTextPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      if (colorName.isNotEmpty) ...[
                        const Gap(4),
                        Text(
                          colorName,
                          style: const TextStyle(
                            color: AppColors.homeTextSecondary,
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                      const Gap(6),
                      Text(
                        '${price.thousandFormat()} $currency',
                        style: const TextStyle(
                          color: AppColors.homeTextPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Gap(18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ProductSizeSelector(
              sizes: _sizes,
              selectedSize: _selectedSize,
              onSizeSelected: (size) => setState(() => _selectedSize = size),
            ),
          ),
          const Gap(14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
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
                if (outOfStock.isNotEmpty)
                  Text(
                    l10n.productOutOfStockSize(outOfStock.join(', ')),
                    style: const TextStyle(
                      color: AppColors.homeTextSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
              ],
            ),
          ),
          const Gap(18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: BouncyButton(
              onTap: () {
                HapticFeedback.mediumImpact();
                Navigator.of(context).pop(_selectedSize);
              },
              child: Container(
                width: double.infinity,
                height: 54,
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.icons.cart.svg(
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                    ),
                    const Gap(10),
                    Text(
                      l10n.favoriteAddToCartWithSize(_selectedSize),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
