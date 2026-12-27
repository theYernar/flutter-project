import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/presentation/widgets/indicators/smart_refresh.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_greeting_section.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_guest_menu_section.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_guest_section.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_header.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_loyalty_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_menu_section.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_orders_section.dart';

@RoutePage()
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isAuthenticated = context.read<AppBloc>().state is AppAuthenticated;

    return BlocProvider(
      create: (context) {
        final cubit = ProfileCubit(repository: context.repository.profileRepository);
        if (isAuthenticated) {
          cubit.loadProfile();
        }
        return cubit;
      },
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
                onSettingsTap: () {
                  final data = context.read<ProfileCubit>().state.data;
                  final loyalty =
                      data?['loyalty'] as Map<String, dynamic>? ?? const <String, dynamic>{};
                  context.router.push(
                    ProfileSettingsRoute(
                      bonuses: loyalty['bonuses'] as num? ?? 0,
                      tier: '${loyalty['tier'] ?? 'Gold'}',
                    ),
                  );
                },
              ),
              Expanded(
                child: BlocConsumer<AppBloc, AppState>(
                  listenWhen: (previous, current) =>
                      previous is! AppAuthenticated && current is AppAuthenticated,
                  listener: (context, _) => context.read<ProfileCubit>().loadProfile(),
                  builder: (context, appState) {
                    if (appState is! AppAuthenticated) {
                      return const _ProfileGuestBody();
                    }

                    return const _ProfileAuthenticatedBody();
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

class _ProfileGuestBody extends StatelessWidget {
  const _ProfileGuestBody();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(top: 10, bottom: context.viewPadding.bottom + 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileGuestSection(onSignInTap: () => context.router.push(const LoginRoute())),
          const Gap(28),
          ProfileGuestMenuSection(
            onFittingTap: () {},
            onDeliveryAndReturnsTap: () {},
            onContactUsTap: () {},
          ),
        ],
      ),
    );
  }
}

class _ProfileAuthenticatedBody extends StatelessWidget {
  const _ProfileAuthenticatedBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final data = state.data;

        if (data == null) {
          return state.maybeWhen(
            failure: (message, _) => _ProfileFailureView(
              message: message,
              onRetry: () => context.read<ProfileCubit>().loadProfile(),
            ),
            orElse: () => const Center(child: CupertinoActivityIndicator()),
          );
        }

        final registeredName = context.repository.authRepository.currentUserName;
        final userName = (registeredName != null && registeredName.isNotEmpty)
            ? registeredName
            : '${data['user_name'] ?? ''}';
        final loyalty = data['loyalty'] as Map<String, dynamic>? ?? const <String, dynamic>{};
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
                ProfileGreetingSection(
                  userName: userName,
                  onEditTap: () async {
                    await context.router.push(
                      ProfileEditRoute(
                        initialFirstName: userName,
                        initialLastName: '${data['last_name'] ?? ''}',
                        initialPhone: '${data['phone'] ?? ''}',
                        initialEmail: '${data['email'] ?? ''}',
                        initialBirthday: '${data['birthday'] ?? ''}',
                      ),
                    );
                    if (!context.mounted) return;
                    context.read<ProfileCubit>().loadProfile();
                  },
                ),
                const Gap(20),
                ProfileLoyaltyCard(
                  loyalty: loyalty,
                  onTap: () => context.router.push(ElementoClubRoute(loyalty: loyalty)),
                ),
                const Gap(26),
                ProfileOrdersSection(
                  orders: orders,
                  onAllOrdersTap: () async {
                    await context.router.push(ProfileOrdersRoute());
                    if (!context.mounted) return;
                    context.read<ProfileCubit>().loadProfile();
                  },
                  onOrderTap: (order) async {
                    await context.router.push(OrderDetailRoute(order: order));
                    if (!context.mounted) return;
                    context.read<ProfileCubit>().loadProfile();
                  },
                  onGoToCatalogTap: () =>
                      context.router.navigate(const LauncherRoute(children: [CatalogRoute()])),
                ),
                const Gap(24),
                ProfileMenuSection(
                  isStylistOnline: isStylistOnline,
                  onStylistTap: () {},
                  onFittingTap: () {},
                  onAddressesAndPaymentTap: () => context.router.push(ProfileAddressesRoute()),
                  onReturnsTap: () => context.router.push(ProfileReturnsRoute()),
                ),
              ],
            ),
          ),
        );
      },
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
