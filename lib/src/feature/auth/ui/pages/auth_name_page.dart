import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/auth/bloc/auth_name_cubit.dart';
import 'package:sartoria/src/feature/auth/model/app_settings_dto.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_consent_checkbox.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_field_error.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_header.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_labeled_field.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_legal_sheet.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_primary_button.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_step_heading.dart';
import 'package:sartoria/src/feature/product/ui/widgets/info_page_sheet.dart';

@RoutePage()
class AuthNamePage extends StatelessWidget {
  const AuthNamePage({this.phone = '', this.registrationToken = '', super.key});

  final String phone;
  final String registrationToken;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthNameCubit(repository: context.repository.authRepository),
      child: _AuthNamePageContent(phone: phone, registrationToken: registrationToken),
    );
  }
}

class _AuthNamePageContent extends StatefulWidget {
  const _AuthNamePageContent({required this.phone, required this.registrationToken});

  final String phone;
  final String registrationToken;

  @override
  State<_AuthNamePageContent> createState() => _AuthNamePageContentState();
}

class _AuthNamePageContentState extends State<_AuthNamePageContent> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _onCreateAccount() async {
    final cubit = context.read<AuthNameCubit>();
    final success = await cubit.submitRegistration(registrationToken: widget.registrationToken);
    if (!mounted) return;
    if (!success) {
      HapticFeedback.lightImpact();
      return;
    }

    context.focusScope.unfocus();
    context.read<AppBloc>().add(const AppEvent.signedIn());
    final hasProfileInStack = context.router.stack.any((route) => route.name == ProfileRoute.name);
    if (hasProfileInStack) {
      context.router.popUntilRouteWithName(ProfileRoute.name);
      return;
    }

    context.router.popUntilRoot();
  }

  void _openLegalSheet({required String pageKey, required String title}) {
    final slug = context.repository.authRepository.cachedSettings?.pageSlug(pageKey);
    if (slug != null && slug.isNotEmpty) {
      InfoPageSheet.show(context, slug: slug, fallbackTitle: title);
      return;
    }
    AuthLegalSheet.show(context, title: title, body: context.localized.authLegalPlaceholderBody);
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
              AuthHeader(
                leading: AuthHeaderLeading.back,
                onLeadingTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: BlocBuilder<AuthNameCubit, AuthNameState>(
                  builder: (context, state) {
                    return SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(20, 24, 20, context.viewPadding.bottom + 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AuthStepHeading(
                            title: l10n.authNameTitle,
                            subtitle: l10n.authNameSubtitle,
                          ),
                          const Gap(AppGaps.xl),
                          AuthLabeledField(
                            label: l10n.authNameLabel,
                            controller: _nameController,
                            hasError: state.showNameError,
                            keyboardType: TextInputType.name,
                            textCapitalization: TextCapitalization.words,
                            textInputAction: TextInputAction.done,
                            onChanged: (value) =>
                                context.read<AuthNameCubit>().onNameChanged(value),
                            onSubmitted: _onCreateAccount,
                          ),
                          if (state.showNameError) ...[
                            const Gap(10),
                            AuthFieldError(
                              message: state.nameErrorMessage ?? l10n.authNameErrorEmpty,
                            ),
                          ],
                          const Gap(AppGaps.lg),
                          AuthConsentCheckbox(
                            isChecked: state.isConsentAccepted,
                            hasError: state.showConsentError,
                            onToggle: () => context.read<AuthNameCubit>().toggleConsent(),
                            onTermsTap: () =>
                                _openLegalSheet(pageKey: 'terms', title: l10n.authTermsTitle),
                            onPrivacyTap: () =>
                                _openLegalSheet(pageKey: 'privacy', title: l10n.authPrivacyTitle),
                          ),
                          if (state.submitErrorMessage != null) ...[
                            const Gap(AppGaps.md),
                            AuthFieldError(message: state.submitErrorMessage!),
                          ],
                          const Gap(AppGaps.xl),
                          AuthPrimaryButton(
                            label: l10n.authCreateAccount,
                            isLoading: state.isSubmitting,
                            onTap: _onCreateAccount,
                          ),
                        ],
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
