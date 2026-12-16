import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class ProductExpandedDetails extends StatelessWidget {
  const ProductExpandedDetails({required this.data, super.key});

  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final description = '${data['description'] ?? ''}';
    final composition = '${data['composition'] ?? ''}';
    final care = '${data['care'] ?? ''}';
    final modelInfo = '${data['model_info'] ?? ''}';
    final deliveryDetails = '${data['delivery_details'] ?? ''}';
    final returnDetails = '${data['return_details'] ?? ''}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (description.isNotEmpty) ...[
                _DetailLabel(text: l10n.productDescription),
                const Gap(6),
                Text(
                  description,
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w400,
                    height: 1.45,
                  ),
                ),
              ],
              if (composition.isNotEmpty || care.isNotEmpty) ...[
                const Gap(18),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (composition.isNotEmpty)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _DetailLabel(text: l10n.productComposition),
                            const Gap(4),
                            Text(
                              composition,
                              style: const TextStyle(
                                color: AppColors.homeTextPrimary,
                                fontSize: 14.5,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (composition.isNotEmpty && care.isNotEmpty) const Gap(16),
                    if (care.isNotEmpty)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _DetailLabel(text: l10n.productCare),
                            const Gap(4),
                            Text(
                              care,
                              style: const TextStyle(
                                color: AppColors.homeTextPrimary,
                                fontSize: 14.5,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
              if (modelInfo.isNotEmpty) ...[
                const Gap(16),
                _DetailLabel(text: l10n.productOnModel),
                const Gap(4),
                Text(
                  modelInfo,
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ],
          ),
        ),
        const Gap(20),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
        ),
        _ExpandableInfoRow(title: l10n.productDeliveryAndPayment, body: deliveryDetails),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
        ),
        _ExpandableInfoRow(title: l10n.productReturnPolicy, body: returnDetails),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
        ),
      ],
    );
  }
}

class _DetailLabel extends StatelessWidget {
  const _DetailLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.homeTextSecondary,
        fontSize: 11.5,
        fontWeight: FontWeight.w400,
        letterSpacing: 1.1,
      ),
    );
  }
}

class _ExpandableInfoRow extends StatefulWidget {
  const _ExpandableInfoRow({required this.title, required this.body});

  final String title;
  final String body;

  @override
  State<_ExpandableInfoRow> createState() => _ExpandableInfoRowState();
}

class _ExpandableInfoRowState extends State<_ExpandableInfoRow> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => setState(() => _expanded = !_expanded),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    color: AppColors.homeTextPrimary,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                AnimatedRotation(
                  duration: const Duration(milliseconds: 200),
                  turns: _expanded ? 0.5 : 0,
                  child: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColors.homeTextPrimary,
                    size: 22,
                  ),
                ),
              ],
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  widget.body,
                  style: const TextStyle(
                    color: AppColors.homeTextSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.45,
                  ),
                ),
              ),
              crossFadeState: _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 200),
            ),
          ],
        ),
      ),
    );
  }
}
