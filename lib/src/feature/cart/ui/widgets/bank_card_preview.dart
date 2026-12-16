import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class BankCardPreview extends StatelessWidget {
  const BankCardPreview({required this.rawNumber, required this.expiry, super.key});

  final String rawNumber;
  final String expiry;

  String get _digits => rawNumber.replaceAll(RegExp(r'\D'), '');

  String get _displayNumber {
    final digits = _digits;
    if (digits.isEmpty) return '••••  ••••  ••••  ••••';

    final buffer = StringBuffer();
    for (var i = 0; i < 16; i++) {
      if (i > 0 && i % 4 == 0) buffer.write('  ');
      buffer.write(i < digits.length ? digits[i] : '•');
    }
    return buffer.toString();
  }

  String? get _detectedBrand {
    final digits = _digits;
    if (digits.isEmpty) return null;
    if (digits.startsWith('4')) return 'visa';
    if (digits.startsWith('5') || digits.startsWith('2')) return 'mastercard';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final brand = _detectedBrand;
    final displayExpiry = expiry.trim().isNotEmpty
        ? expiry.trim()
        : context.localized.paymentCardExpiryHint;

    return Container(
      width: double.infinity,
      height: 196,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2D2925), Color(0xFF1A1816)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 44,
                height: 32,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFC2A373), Color(0xFFA48557)],
                  ),
                ),
              ),
              if (brand == 'visa')
                const Text(
                  'VISA',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.4,
                  ),
                )
              else if (brand == 'mastercard')
                const SizedBox(
                  width: 34,
                  height: 22,
                  child: Stack(
                    children: [
                      Positioned(left: 0, top: 0, child: _PreviewDot(color: Color(0xFFC4A46C))),
                      Positioned(right: 0, top: 0, child: _PreviewDot(color: AppColors.brandBrown)),
                    ],
                  ),
                ),
            ],
          ),
          const Spacer(),
          Text(
            _displayNumber,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w400,
              letterSpacing: 1.4,
            ),
          ),
          const Gap(18),
          Text(
            displayExpiry,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 14,
              fontWeight: FontWeight.w400,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewDot extends StatelessWidget {
  const _PreviewDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
