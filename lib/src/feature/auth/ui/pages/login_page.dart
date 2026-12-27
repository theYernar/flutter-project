import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/auth/bloc/auth_phone_cubit.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_field_error.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_header.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_labeled_field.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_password_tabs.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_primary_button.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_step_heading.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/kz_phone_input_formatter.dart';

@RoutePage()
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AuthPhoneCubit(repository: context.repository.authRepository)..loadSettings(),
      child: const _LoginPageContent(),
    );
  }
}

class _LoginPageContent extends StatefulWidget {
  const _LoginPageContent();

  @override
  State<_LoginPageContent> createState() => _LoginPageContentState();
}

class _LoginPageContentState extends State<_LoginPageContent> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _onContinue() async {
    final cubit = context.read<AuthPhoneCubit>();
    if (cubit.state.isSmsEnabled) {
      final response = await cubit.submitSmsPhone();
      if (!mounted) return;
      if (response == null) {
        HapticFeedback.lightImpact();
        return;
      }

      context.focusScope.unfocus();
      context.router.push(
        AuthOtpRoute(
          phone: cubit.state.formattedPhone,
          initialResendSeconds: response.resendIn ?? 45,
          codeLength: response.codeLength ?? 4,
        ),
      );
      return;
    }

    final signedIn = await cubit.submitPasswordAuth();
    if (!mounted) return;
    if (!signedIn) {
      HapticFeedback.lightImpact();
      return;
    }

    context.focusScope.unfocus();
    context.read<AppBloc>().add(const AppEvent.signedIn());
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

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              AuthHeader(
                leading: AuthHeaderLeading.close,
                onLeadingTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: BlocBuilder<AuthPhoneCubit, AuthPhoneState>(
                  builder: (context, state) {
                    final cubit = context.read<AuthPhoneCubit>();
                    final isRegister = state.passwordTab == AuthPasswordTab.register;
                    final subtitle = state.isSmsEnabled
                        ? l10n.authPhoneSubtitle
                        : isRegister
                        ? l10n.authPasswordRegisterSubtitle
                        : l10n.authPasswordLoginSubtitle;
                    final ctaLabel = state.isSmsEnabled
                        ? l10n.authContinue
                        : isRegister
                        ? l10n.authCreateAccount
                        : l10n.authSignInButton;
                    final passwordError =
                        state.passwordErrorMessage ??
                        (isRegister ? l10n.authPasswordErrorShort : l10n.authPasswordErrorEmpty);

                    return SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(20, 24, 20, context.viewPadding.bottom + 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AuthStepHeading(title: l10n.authPhoneTitle, subtitle: subtitle),
                          if (!state.isSmsEnabled) ...[
                            const Gap(AppGaps.lg),
                            AuthPasswordTabs(
                              selectedTab: state.passwordTab,
                              onTabSelected: cubit.selectPasswordTab,
                            ),
                          ],
                          const Gap(AppGaps.xl),
                          if (!state.isSmsEnabled && isRegister) ...[
                            AuthLabeledField(
                              label: l10n.authNameLabel,
                              controller: _nameController,
                              hasError: state.nameErrorMessage != null,
                              keyboardType: TextInputType.name,
                              textCapitalization: TextCapitalization.words,
                              textInputAction: TextInputAction.next,
                              onChanged: cubit.onNameChanged,
                            ),
                            if (state.nameErrorMessage != null) ...[
                              const Gap(10),
                              AuthFieldError(message: state.nameErrorMessage!),
                            ],
                            const Gap(AppGaps.md),
                          ],
                          AuthLabeledField(
                            label: l10n.authPhoneLabel,
                            controller: _phoneController,
                            leadingPrefix: '+7 ',
                            hintText: '··· ··· ·· ··',
                            hasError: state.hasError,
                            keyboardType: TextInputType.phone,
                            textInputAction: state.isSmsEnabled
                                ? TextInputAction.done
                                : TextInputAction.next,
                            inputFormatters: const [KzPhoneInputFormatter()],
                            onChanged: cubit.onDigitsChanged,
                            onSubmitted: state.isSmsEnabled ? _onContinue : null,
                          ),
                          if (state.hasError) ...[
                            const Gap(10),
                            AuthFieldError(
                              message: state.phoneErrorMessage ?? l10n.authPhoneErrorIncomplete,
                            ),
                          ],
                          if (!state.isSmsEnabled) ...[
                            const Gap(AppGaps.md),
                            AuthLabeledField(
                              label: l10n.authPasswordLabel,
                              controller: _passwordController,
                              isPassword: true,
                              hasError: state.showPasswordError,
                              textInputAction: TextInputAction.done,
                              onChanged: cubit.onPasswordChanged,
                              onSubmitted: _onContinue,
                            ),
                            if (state.showPasswordError) ...[
                              const Gap(10),
                              AuthFieldError(message: passwordError),
                            ],
                          ],
                          if (state.submitErrorMessage != null) ...[
                            const Gap(AppGaps.md),
                            AuthFieldError(message: state.submitErrorMessage!),
                          ],
                          const Gap(AppGaps.xl),
                          AuthPrimaryButton(
                            label: ctaLabel,
                            isLoading: state.isSubmitting,
                            onTap: _onContinue,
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
