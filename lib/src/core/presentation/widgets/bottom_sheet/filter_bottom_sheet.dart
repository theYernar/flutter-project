import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/bottom_sheet/filter_color_selector.dart';
import 'package:sartoria/src/core/presentation/widgets/bottom_sheet/filter_pill_chip.dart';
import 'package:sartoria/src/core/presentation/widgets/bottom_sheet/filter_price_range.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({this.initialFilters, this.resultsCount = 12, super.key});

  final Map<String, dynamic>? initialFilters;
  final int resultsCount;

  static Future<Map<String, dynamic>?> show(
    BuildContext context, {
    Map<String, dynamic>? initialFilters,
    int resultsCount = 12,
  }) {
    return showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.homeBg,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => FilterBottomSheet(initialFilters: initialFilters, resultsCount: resultsCount),
    );
  }

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  static const List<String> _sizes = ['XS', 'S', 'M', 'L', 'XL'];

  late String _selectedSort;
  late Set<String> _selectedSizes;
  late Set<String> _selectedColors;
  late Set<String> _selectedLengths;
  late final TextEditingController _minPriceController;
  late final TextEditingController _maxPriceController;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialFilters ?? const <String, dynamic>{};
    _selectedSort = initial['sort'] as String? ?? 'newest';
    _selectedSizes = Set<String>.from(
      (initial['sizes'] as List<dynamic>? ?? const ['S']).map((e) => '$e'),
    );
    _selectedColors = Set<String>.from(
      (initial['colors'] as List<dynamic>? ?? const ['graphite']).map((e) => '$e'),
    );
    _selectedLengths = Set<String>.from(
      (initial['lengths'] as List<dynamic>? ?? const ['midi']).map((e) => '$e'),
    );
    _minPriceController = TextEditingController(text: '${initial['min_price'] ?? '30000'}');
    _maxPriceController = TextEditingController(text: '${initial['max_price'] ?? '80000'}');
  }

  void _toggleSetItem(Set<String> target, String value) {
    setState(() {
      if (!target.add(value)) {
        target.remove(value);
      }
    });
  }

  void _resetAll() {
    HapticFeedback.selectionClick();
    setState(() {
      _selectedSort = 'recommended';
      _selectedSizes.clear();
      _selectedColors.clear();
      _selectedLengths.clear();
      _minPriceController.clear();
      _maxPriceController.clear();
    });
  }

  void _apply() {
    HapticFeedback.mediumImpact();
    Navigator.of(context).pop<Map<String, dynamic>>({
      'sort': _selectedSort,
      'sizes': _selectedSizes.toList(),
      'colors': _selectedColors.toList(),
      'lengths': _selectedLengths.toList(),
      'min_price': int.tryParse(_minPriceController.text.trim()),
      'max_price': int.tryParse(_maxPriceController.text.trim()),
    });
  }

  @override
  void dispose() {
    _minPriceController.dispose();
    _maxPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    final sortOptions = [
      {'id': 'recommended', 'label': l10n.filterSortRecommended},
      {'id': 'newest', 'label': l10n.filterSortNewest},
      {'id': 'price_asc', 'label': l10n.filterSortPriceAsc},
      {'id': 'price_desc', 'label': l10n.filterSortPriceDesc},
    ];

    final colorOptions = [
      {'id': 'grey', 'label': l10n.filterColorGrey, 'color': 0xFF8E8C8A},
      {'id': 'graphite', 'label': l10n.filterColorGraphite, 'color': 0xFF3B3B3D},
      {'id': 'chocolate', 'label': l10n.filterColorChocolate, 'color': 0xFF4A382E},
      {'id': 'milk', 'label': l10n.filterColorMilk, 'color': 0xFFEAE3D5, 'has_border': true},
      {'id': 'black', 'label': l10n.filterColorBlack, 'color': 0xFF1A1815},
    ];

    final lengthOptions = [
      {'id': 'mini', 'label': l10n.filterLengthMini},
      {'id': 'midi', 'label': l10n.filterLengthMidi},
      {'id': 'maxi', 'label': l10n.filterLengthMaxi},
    ];

    return Padding(
      padding: EdgeInsets.only(bottom: context.viewInsets.bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: context.screenSize.height * 0.9),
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
              padding: const EdgeInsets.fromLTRB(16, 12, 12, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.filterTitle,
                    style: const TextStyle(
                      color: AppColors.homeTextPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  BouncyButton(
                    onTap: () => Navigator.of(context).pop(),
                    child: const SizedBox(
                      width: 36,
                      height: 36,
                      child: Center(
                        child: Icon(
                          Icons.close_rounded,
                          color: AppColors.homeTextPrimary,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _FilterSectionLabel(label: l10n.filterSort),
                    const Gap(10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final option in sortOptions)
                          FilterPillChip(
                            label: option['label'] ?? '',
                            isSelected: _selectedSort == option['id'],
                            onTap: () => setState(() => _selectedSort = option['id'] ?? ''),
                          ),
                      ],
                    ),
                    const Divider(height: 32, thickness: 1, color: AppColors.profileDivider),
                    _FilterSectionLabel(label: l10n.filterSize),
                    const Gap(10),
                    Row(
                      children: [
                        for (var i = 0; i < _sizes.length; i++) ...[
                          if (i > 0) const Gap(8),
                          Expanded(
                            child: FilterPillChip(
                              label: _sizes[i],
                              expand: true,
                              isSelected: _selectedSizes.contains(_sizes[i]),
                              onTap: () => _toggleSetItem(_selectedSizes, _sizes[i]),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const Divider(height: 32, thickness: 1, color: AppColors.profileDivider),
                    _FilterSectionLabel(label: l10n.filterColor),
                    const Gap(12),
                    FilterColorSelector(
                      options: colorOptions,
                      selectedIds: _selectedColors,
                      onColorToggled: (id) => _toggleSetItem(_selectedColors, id),
                    ),
                    const Divider(height: 32, thickness: 1, color: AppColors.profileDivider),
                    _FilterSectionLabel(label: l10n.filterPrice),
                    const Gap(10),
                    FilterPriceRange(
                      minController: _minPriceController,
                      maxController: _maxPriceController,
                    ),
                    const Divider(height: 32, thickness: 1, color: AppColors.profileDivider),
                    _FilterSectionLabel(label: l10n.filterLength),
                    const Gap(10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final option in lengthOptions)
                          FilterPillChip(
                            label: option['label'] ?? '',
                            isSelected: _selectedLengths.contains(option['id']),
                            onTap: () => _toggleSetItem(_selectedLengths, option['id'] ?? ''),
                          ),
                      ],
                    ),
                    const Divider(height: 32, thickness: 1, color: AppColors.profileDivider),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, context.viewPadding.bottom + 16),
              child: Row(
                children: [
                  BouncyButton(
                    onTap: _resetAll,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                      child: Text(
                        l10n.filterReset,
                        style: const TextStyle(
                          color: AppColors.homeTextPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.homeTextPrimary,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  BouncyButton(
                    onTap: _apply,
                    child: Container(
                      height: 52,
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      decoration: BoxDecoration(
                        color: AppColors.black,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        l10n.filterShowItems(widget.resultsCount),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterSectionLabel extends StatelessWidget {
  const _FilterSectionLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.homeActionLink,
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
