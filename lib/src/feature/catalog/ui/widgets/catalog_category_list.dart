import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class CatalogCategoryList extends StatelessWidget {
  const CatalogCategoryList({required this.categories, required this.onCategoryTap, super.key});

  final List<Map<String, dynamic>> categories;
  final ValueChanged<Map<String, dynamic>> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        for (var i = 0; i < categories.length; i++) ...[
          if (i > 0)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
            ),
          _CatalogCategoryRow(category: categories[i], onTap: () => onCategoryTap(categories[i])),
        ],
      ],
    );
  }
}

class _CatalogCategoryRow extends StatelessWidget {
  const _CatalogCategoryRow({required this.category, required this.onTap});

  final Map<String, dynamic> category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final title = '${category['title'] ?? ''}';
    final trailingText = category['trailing_text'] as String?;
    final isAccent = category['is_accent'] == true;
    final textColor = isAccent ? AppColors.saleAccent : AppColors.homeTextPrimary;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  height: 1.25,
                ),
              ),
            ),
            if (trailingText != null && trailingText.isNotEmpty) ...[
              Text(
                trailingText,
                style: TextStyle(
                  color: isAccent ? AppColors.saleAccent : AppColors.homeTextSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Gap(8),
            ],
            const Icon(Icons.chevron_right_rounded, color: AppColors.homeTextSecondary, size: 20),
          ],
        ),
      ),
    );
  }
}
