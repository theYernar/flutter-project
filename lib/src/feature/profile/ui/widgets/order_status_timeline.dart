import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class OrderStatusTimeline extends StatelessWidget {
  const OrderStatusTimeline({required this.steps, super.key});

  final List<Map<String, dynamic>> steps;

  @override
  Widget build(BuildContext context) {
    if (steps.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        for (var i = 0; i < steps.length; i++)
          _OrderTimelineStepRow(
            title: '${steps[i]['title'] ?? ''}',
            subtitle: '${steps[i]['subtitle'] ?? ''}',
            stepState: '${steps[i]['state'] ?? 'upcoming'}',
            isLast: i == steps.length - 1,
          ),
      ],
    );
  }
}

class _OrderTimelineStepRow extends StatelessWidget {
  const _OrderTimelineStepRow({
    required this.title,
    required this.subtitle,
    required this.stepState,
    required this.isLast,
  });

  final String title;
  final String subtitle;
  final String stepState;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final isUpcoming = stepState == 'upcoming';
    final isCurrent = stepState == 'current';

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                _TimelineStepDot(stepState: stepState),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      margin: const EdgeInsets.symmetric(vertical: 2),
                      color: AppColors.profileCardBorder,
                    ),
                  ),
              ],
            ),
          ),
          const Gap(14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: (isCurrent ? AppTextStyles.fs16w500 : AppTextStyles.fs16w400).copyWith(
                      color: isUpcoming ? AppColors.homeTextSecondary : AppColors.black,
                    ),
                  ),
                  if (subtitle.isNotEmpty) ...[
                    const Gap(2),
                    Text(
                      subtitle,
                      style: AppTextStyles.fs14w400.copyWith(color: AppColors.homeTextSecondary),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineStepDot extends StatelessWidget {
  const _TimelineStepDot({required this.stepState});

  final String stepState;

  @override
  Widget build(BuildContext context) {
    if (stepState == 'completed') {
      return Container(
        width: 24,
        height: 24,
        decoration: const BoxDecoration(color: AppColors.black, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: const Icon(Icons.check_rounded, size: 14, color: Colors.white),
      );
    }

    if (stepState == 'current') {
      return Container(
        width: 24,
        height: 24,
        decoration: const BoxDecoration(color: AppColors.brandBrown, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        ),
      );
    }

    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: AppColors.homeBg,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.authInputBorder, width: 1.2),
      ),
    );
  }
}
