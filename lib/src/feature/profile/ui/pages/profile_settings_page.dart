import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/app/bloc/locale_cubit.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/auth/model/app_settings_dto.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_legal_sheet.dart';
import 'package:sartoria/src/feature/product/ui/widgets/info_page_sheet.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/settings_icon_tile.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/settings_language_sheet.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/settings_logout_sheet.dart';

@RoutePage()
class ProfileSettingsPage extends StatelessWidget {
  const ProfileSettingsPage({this.bonuses = 0, this.tier = 'Gold', super.key});

  final num bonuses;
  final String tier;

  Future<void> _onLanguageTap(BuildContext context, String currentCode) async {
    final selected = await SettingsLanguageSheet.show(context, initialLanguageCode: currentCode);
    if (selected == null || !context.mounted) return;
    context.read<LocaleCubit>().setLocale(Locale(selected));
  }

  Future<void> _onLogoutTap(BuildContext context) async {
    final shouldLogout = await SettingsLogoutSheet.show(context);
    if (shouldLogout != true || !context.mounted) return;
    context.read<AppBloc>().add(const AppEvent.loggedOut());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final localeCode = context.watch<LocaleCubit>().state.languageCode;
    final isAuthenticated = context.watch<AppBloc>().state is AppAuthenticated;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              ProfileSubpageHeader(
                title: l10n.settingsTitle,
                onBackTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(top: 12, bottom: context.viewPadding.bottom + 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSizes.pagePadding,
                          4,
                          AppSizes.pagePadding,
                          6,
                        ),
                        child: Text(
                          l10n.settingsSectionApp,
                          style: AppTextStyles.fs16w500.copyWith(color: AppColors.black),
                        ),
                      ),
                      SettingsIconTile(
                        icon: Icons.language_rounded,
                        title: l10n.settingsLanguage,
                        trailingValue: SettingsLanguageSheet.displayNameForCode(localeCode),
                        onTap: () => _onLanguageTap(context, localeCode),
                      ),
                      SettingsIconTile(
                        icon: Icons.location_on_outlined,
                        title: l10n.settingsCountryAndCurrency,
                        trailingValue: l10n.settingsCountryKazakhstan,
                        onTap: () {},
                      ),
                      SettingsIconTile(
                        icon: Icons.description_outlined,
                        title: l10n.settingsDocuments,
                        onTap: () {
                          final settings = context.repository.authRepository.cachedSettings;
                          final slug = settings?.pageSlug('terms') ?? settings?.pageSlug('privacy');
                          if (slug != null && slug.isNotEmpty) {
                            InfoPageSheet.show(
                              context,
                              slug: slug,
                              fallbackTitle: l10n.settingsDocuments,
                            );
                            return;
                          }
                          AuthLegalSheet.show(
                            context,
                            title: l10n.settingsDocuments,
                            body: l10n.authLegalPlaceholderBody,
                          );
                        },
                      ),
                      if (isAuthenticated) ...[
                        const Gap(28),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSizes.pagePadding,
                            0,
                            AppSizes.pagePadding,
                            6,
                          ),
                          child: Text(
                            l10n.settingsSectionAccount,
                            style: AppTextStyles.fs16w500.copyWith(color: AppColors.black),
                          ),
                        ),
                        SettingsIconTile(
                          icon: Icons.logout_rounded,
                          title: l10n.settingsLogout,
                          showChevron: false,
                          onTap: () => _onLogoutTap(context),
                        ),
                        SettingsIconTile(
                          icon: Icons.delete_outline_rounded,
                          title: l10n.settingsDeleteAccount,
                          showChevron: false,
                          isDestructive: true,
                          onTap: () =>
                              context.router.push(DeleteAccountRoute(bonuses: bonuses, tier: tier)),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
