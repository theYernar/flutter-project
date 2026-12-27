import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_field_error.dart';
import 'package:sartoria/src/feature/profile/bloc/delete_account_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_sticky_pill_button.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class DeleteAccountPage extends StatelessWidget {
  const DeleteAccountPage({this.bonuses = 0, this.tier = 'Gold', super.key});

  final num bonuses;
  final String tier;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DeleteAccountCubit(repository: context.repository.profileRepository),
      child: _DeleteAccountContent(bonuses: bonuses, tier: tier),
    );
  }
}

class _DeleteAccountContent extends StatelessWidget {
  const _DeleteAccountContent({required this.bonuses, required this.tier});

  final num bonuses;
  final String tier;

  Future<void> _onDelete(BuildContext context) async {
    final deleted = await context.read<DeleteAccountCubit>().deleteAccount();
    if (!deleted || !context.mounted) return;
    context.read<AppBloc>().add(const AppEvent.sessionExpired());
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
          child: BlocBuilder<DeleteAccountCubit, DeleteAccountState>(
            builder: (context, state) {
              return Column(
                children: [
                  ProfileSubpageHeader(
                    title: l10n.deleteAccountHeaderTitle,
                    onBackTap: () => context.router.maybePop(),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSizes.pagePadding,
                        12,
                        AppSizes.pagePadding,
                        24,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.deleteAccountTitle,
                            style: const TextStyle(
                              color: AppColors.black,
                              fontSize: 30,
                              fontWeight: FontWeight.w400,
                              height: 1.15,
                            ),
                          ),
                          const Gap(6),
                          Text(
                            l10n.deleteAccountSubtitle,
                            style: AppTextStyles.fs15w400.copyWith(
                              color: AppColors.homeTextSecondary,
                            ),
                          ),
                          const Gap(20),
                          _DeleteConsequenceRow(
                            icon: Icons.card_giftcard_outlined,
                            label: l10n.deleteAccountLoseBonuses(bonuses.thousandFormat(), tier),
                          ),
                          _DeleteConsequenceRow(
                            icon: Icons.favorite_border_rounded,
                            label: l10n.deleteAccountLoseFavorites,
                          ),
                          _DeleteConsequenceRow(
                            icon: Icons.inventory_2_outlined,
                            label: l10n.deleteAccountLoseOrders,
                          ),
                          _DeleteConsequenceRow(
                            icon: Icons.credit_card_outlined,
                            label: l10n.deleteAccountLoseAddresses,
                          ),
                          const Gap(20),
                          GestureDetector(
                            onTap: () {
                              HapticFeedback.selectionClick();
                              context.read<DeleteAccountCubit>().toggleConfirmation();
                            },
                            behavior: HitTestBehavior.opaque,
                            child: Row(
                              children: [
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 140),
                                  width: AppSizes.checkbox,
                                  height: AppSizes.checkbox,
                                  decoration: BoxDecoration(
                                    color: state.isConfirmed ? AppColors.black : AppColors.homeBg,
                                    borderRadius: BorderRadius.circular(7),
                                    border: Border.all(
                                      color: state.isConfirmed
                                          ? AppColors.black
                                          : AppColors.authInputBorder,
                                      width: 1.5,
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: state.isConfirmed
                                      ? const Icon(
                                          Icons.check_rounded,
                                          size: 16,
                                          color: Colors.white,
                                        )
                                      : null,
                                ),
                                const Gap(AppGaps.md),
                                Expanded(
                                  child: Text(
                                    l10n.deleteAccountConfirmCheckbox,
                                    style: AppTextStyles.fs15w400.copyWith(color: AppColors.black),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (state.errorMessage != null) ...[
                            const Gap(AppGaps.md),
                            AuthFieldError(message: state.errorMessage!),
                          ],
                        ],
                      ),
                    ),
                  ),
                  ProfileStickyPillButton(
                    label: l10n.settingsDeleteAccount,
                    isEnabled: state.isConfirmed,
                    isLoading: state.isSubmitting,
                    enabledFillColor: AppColors.saleAccent,
                    onTap: () => _onDelete(context),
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

class _DeleteConsequenceRow extends StatelessWidget {
  const _DeleteConsequenceRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            children: [
              Icon(icon, size: 22, color: AppColors.black),
              const Gap(14),
              Expanded(
                child: Text(label, style: AppTextStyles.fs16w400.copyWith(color: AppColors.black)),
              ),
            ],
          ),
        ),
        const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
      ],
    );
  }
}
