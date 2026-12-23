import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_status_result_view.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_sticky_pill_button.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class OrderReturnSuccessPage extends StatelessWidget {
  const OrderReturnSuccessPage({
    required this.refundAmount,
    this.currency = '₸',
    this.isCourierPickup = true,
    super.key,
  });

  final num refundAmount;
  final String currency;
  final bool isCourierPickup;

  void _onDone(BuildContext context) {
    final hasProfile = context.router.stack.any((route) => route.name == ProfileRoute.name);
    if (hasProfile) {
      context.router.popUntilRouteWithName(ProfileRoute.name);
      return;
    }
    context.router.popUntilRoot();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final formattedAmount = refundAmount.thousandFormat();
    final subtitle = isCourierPickup
        ? l10n.returnSuccessCourierSubtitle(
            formattedAmount,
            currency,
            l10n.returnSuccessPeriodDefault,
            l10n.returnSuccessSlotDefault,
          )
        : l10n.returnSuccessBoutiqueSubtitle(
            formattedAmount,
            currency,
            l10n.returnSuccessPeriodDefault,
          );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              ProfileSubpageHeader(title: l10n.returnHeaderTitle),
              Expanded(
                child: ProfileStatusResultView(
                  icon: Icons.check_circle_outline_rounded,
                  title: l10n.returnSuccessTitle,
                  subtitle: subtitle,
                ),
              ),
              ProfileStickyPillButton(label: l10n.commonDone, onTap: () => _onDone(context)),
            ],
          ),
        ),
      ),
    );
  }
}
