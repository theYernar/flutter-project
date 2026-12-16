import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class HomeRecentSearchesSection extends StatelessWidget {
  const HomeRecentSearchesSection({
    required this.queries,
    required this.onQueryTap,
    required this.onClearTap,
    super.key,
  });

  final List<String> queries;
  final ValueChanged<String> onQueryTap;
  final VoidCallback onClearTap;

  @override
  Widget build(BuildContext context) {
    if (queries.isEmpty) return const SizedBox.shrink();

    final l10n = context.localized;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                l10n.searchRecentQueries,
                style: const TextStyle(
                  color: AppColors.homeTextPrimary,
                  fontSize: 19,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                ),
              ),
              BouncyButton(
                onTap: onClearTap,
                child: Text(
                  l10n.searchClear,
                  style: const TextStyle(
                    color: AppColors.homeActionLink,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.homeActionLink,
                  ),
                ),
              ),
            ],
          ),
          const Gap(14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final query in queries)
                _RecentQueryChip(label: query, onTap: () => onQueryTap(query)),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecentQueryChip extends StatelessWidget {
  const _RecentQueryChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyButton(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: AppColors.homeBg,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: AppColors.homeSearchChipBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.history_rounded, size: 17, color: AppColors.homeActionLink),
            const Gap(8),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
