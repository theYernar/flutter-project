import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_status_result_view.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_sticky_pill_button.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class OrderReviewSuccessPage extends StatelessWidget {
  const OrderReviewSuccessPage({super.key});

  void _onDone(BuildContext context) {
    final stack = context.router.stack;
    if (stack.any((route) => route.name == ProfileOrdersRoute.name)) {
      context.router.popUntilRouteWithName(ProfileOrdersRoute.name);
      return;
    }
    if (stack.any((route) => route.name == ProfileRoute.name)) {
      context.router.popUntilRouteWithName(ProfileRoute.name);
      return;
    }
    context.router.popUntilRoot();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              ProfileSubpageHeader(title: l10n.reviewHeaderTitle),
              Expanded(
                child: ProfileStatusResultView(
                  icon: Icons.star_outline_rounded,
                  title: l10n.reviewSuccessTitle,
                  subtitle: l10n.reviewSuccessSubtitle,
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
