import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class PaymentBrandBadge extends StatelessWidget {
  const PaymentBrandBadge({required this.brand, super.key});

  final String brand;

  @override
  Widget build(BuildContext context) {
    final normalized = brand.toLowerCase();

    if (normalized == 'visa') {
      return Container(
        width: 48,
        height: 32,
        decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(8)),
        alignment: Alignment.center,
        child: const Text(
          'VISA',
          style: TextStyle(
            color: Colors.white,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
      );
    }

    if (normalized == 'mastercard') {
      return Container(
        width: 48,
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.homeSearchFill,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: const SizedBox(
          width: 24,
          height: 15,
          child: Stack(
            children: [
              Positioned(left: 0, top: 0, child: _BrandDot(color: Color(0xFFC4A46C))),
              Positioned(right: 0, top: 0, child: _BrandDot(color: AppColors.brandBrown)),
            ],
          ),
        ),
      );
    }

    return Container(
      width: 48,
      height: 32,
      decoration: BoxDecoration(
        color: AppColors.homeSearchFill,
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: const Icon(Icons.credit_card_outlined, size: 18, color: AppColors.homeTextPrimary),
    );
  }
}

class _BrandDot extends StatelessWidget {
  const _BrandDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 15,
      height: 15,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
