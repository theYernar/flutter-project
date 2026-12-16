import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/presentation/widgets/indicators/smart_refresh.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_greeting_section.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_header.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_loyalty_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_menu_section.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_orders_section.dart';

@RoutePage()
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProfileCubit(repository: context.repository.profileRepository)..loadProfile(),
      child: const _ProfilePageContent(),
    );
  }
}

class _ProfilePageContent extends StatelessWidget {
  const _ProfilePageContent();

  @override
  Widget build(BuildContext context) {
    final canPop = context.router.canPop();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              ProfileHeader(
                onBackTap: canPop ? () => context.router.maybePop() : null,
                onSettingsTap: () {},
              ),
              Expanded(
                child: BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    final data = state.data;

                    if (data == null) {
                      return state.maybeWhen(
                        failure: (message, _) => _ProfileFailureView(
                          message: message,
                          onRetry: () => context.read<ProfileCubit>().loadProfile(),
                        ),
                        orElse: () => const Center(
                          child: CircularProgressIndicator(color: AppColors.brandBrown),
                        ),
                      );
                    }

                    final userName = '${data['user_name'] ?? ''}';
                    final loyalty =
                        data['loyalty'] as Map<String, dynamic>? ?? const <String, dynamic>{};
                    final orders = (data['orders'] as List<dynamic>? ?? const [])
                        .whereType<Map<String, dynamic>>()
                        .toList();
                    final isStylistOnline = data['stylist_online'] == true;

                    return SmartRefresh(
                      onRefresh: () => context.read<ProfileCubit>().loadProfile(),
                      child: SingleChildScrollView(
                        padding: EdgeInsets.only(top: 10, bottom: context.viewPadding.bottom + 32),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ProfileGreetingSection(userName: userName),
                            const Gap(20),
                            ProfileLoyaltyCard(loyalty: loyalty, onTap: () {}),
                            const Gap(26),
                            ProfileOrdersSection(
                              orders: orders,
                              onAllOrdersTap: () {},
                              onOrderTap: (_) {},
                            ),
                            const Gap(24),
                            ProfileMenuSection(
                              isStylistOnline: isStylistOnline,
                              onStylistTap: () {},
                              onFittingTap: () {},
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileFailureView extends StatelessWidget {
  const _ProfileFailureView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Gap(16),
            AppPrimaryButton(label: context.localized.commonRetry, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
