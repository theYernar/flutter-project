import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/presentation/widgets/indicators/smart_refresh.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_field_error.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_addresses_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_address_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_status_result_view.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_sticky_pill_button.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class ProfileAddressesPage extends StatelessWidget {
  const ProfileAddressesPage({this.initialAddresses = const [], super.key});

  final List<Map<String, dynamic>> initialAddresses;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = ProfileAddressesCubit(
          repository: context.repository.profileRepository,
          initialAddresses: initialAddresses,
        );
        if (initialAddresses.isEmpty) {
          cubit.loadAddresses();
        }
        return cubit;
      },
      child: const _ProfileAddressesContent(),
    );
  }
}

class _ProfileAddressesContent extends StatelessWidget {
  const _ProfileAddressesContent();

  Future<void> _onAddAddress(BuildContext context) async {
    final result = await context.router.push<Map<String, dynamic>>(AddressDetailsRoute());
    if (result == null || !context.mounted) return;
    await context.read<ProfileAddressesCubit>().createAddress(result);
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
          child: BlocBuilder<ProfileAddressesCubit, ProfileAddressesState>(
            builder: (context, state) {
              final cubit = context.read<ProfileAddressesCubit>();

              return Column(
                children: [
                  ProfileSubpageHeader(
                    title: l10n.profileAddressesHeaderTitle,
                    onBackTap: () => context.router.maybePop(),
                  ),
                  if (state.hasLoaded && state.failureMessage != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSizes.pagePadding,
                        8,
                        AppSizes.pagePadding,
                        0,
                      ),
                      child: AuthFieldError(message: state.failureMessage!),
                    ),
                  Expanded(
                    child: !state.hasLoaded && state.isLoading
                        ? const Center(child: CupertinoActivityIndicator())
                        : !state.hasLoaded && state.failureMessage != null
                        ? _AddressesFailureView(
                            message: state.failureMessage!,
                            onRetry: cubit.loadAddresses,
                          )
                        : state.addresses.isEmpty
                        ? ProfileStatusResultView(
                            icon: Icons.location_on_outlined,
                            title: l10n.profileAddressesEmptyTitle,
                            subtitle: l10n.profileAddressesEmptySubtitle,
                            actionLabel: l10n.profileAddAddressButton,
                            onActionTap: () => _onAddAddress(context),
                          )
                        : SmartRefresh(
                            onRefresh: cubit.loadAddresses,
                            child: ListView.separated(
                              padding: const EdgeInsets.fromLTRB(
                                AppSizes.pagePadding,
                                12,
                                AppSizes.pagePadding,
                                24,
                              ),
                              itemCount: state.addresses.length,
                              separatorBuilder: (_, _) => const Gap(AppGaps.md),
                              itemBuilder: (_, index) {
                                final address = state.addresses[index];
                                return ProfileAddressCard(
                                  address: address,
                                  onRemoveTap: () => cubit.deleteAddress('${address['id'] ?? ''}'),
                                );
                              },
                            ),
                          ),
                  ),
                  if (state.addresses.isNotEmpty)
                    ProfileStickyPillButton(
                      label: l10n.profileAddAddressButton,
                      isLoading: state.isMutating,
                      onTap: () => _onAddAddress(context),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AddressesFailureView extends StatelessWidget {
  const _AddressesFailureView({required this.message, required this.onRetry});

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
              style: AppTextStyles.fs15w400.copyWith(color: AppColors.homeTextPrimary),
            ),
            const Gap(AppGaps.lg),
            AppPrimaryButton(label: context.localized.commonRetry, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
