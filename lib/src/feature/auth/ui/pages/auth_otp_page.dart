import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/auth/bloc/auth_otp_cubit.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_field_error.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_header.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_otp_input.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_primary_button.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_resend_code_button.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_step_heading.dart';

@RoutePage()
class AuthOtpPage extends StatelessWidget {
  const AuthOtpPage({
    required this.phone,
    this.initialResendSeconds = 45,
    this.codeLength = 4,
    super.key,
  });

  final String phone;
  final int initialResendSeconds;
  final int codeLength;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthOtpCubit(
        repository: context.repository.authRepository,
        initialSeconds: initialResendSeconds,
        codeLength: codeLength,
      ),
      child: _AuthOtpPageContent(phone: phone),
    );
  }
}

class _AuthOtpPageContent extends StatefulWidget {
  const _AuthOtpPageContent({required this.phone});

  final String phone;

  @override
  State<_AuthOtpPageContent> createState() => _AuthOtpPageContentState();
}

class _AuthOtpPageContentState extends State<_AuthOtpPageContent> {
  final TextEditingController _otpController = TextEditingController();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _onConfirm() async {
    final cubit = context.read<AuthOtpCubit>();
    final response = await cubit.verifyCode(phone: widget.phone);
    if (!mounted) return;
    if (response == null) {
      HapticFeedback.lightImpact();
      return;
    }

    context.focusScope.unfocus();
    if (response.registered == true) {
      context.read<AppBloc>().add(const AppEvent.signedIn());
      final hasProfile = context.router.stack.any((route) => route.name == ProfileRoute.name);
      if (hasProfile) {
        context.router.popUntilRouteWithName(ProfileRoute.name);
        return;
      }
      context.router.popUntilRoot();
      return;
    }

    context.router.push(
      AuthNameRoute(phone: widget.phone, registrationToken: response.registrationToken ?? ''),
    );
  }

  Future<void> _onResend() async {
    _otpController.clear();
    await context.read<AuthOtpCubit>().resendCode(phone: widget.phone);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final displayPhone = widget.phone.trim().isNotEmpty ? widget.phone.trim() : '+7 ··· ··· ·· ··';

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
                child: BlocBuilder<AuthOtpCubit, AuthOtpState>(
                  builder: (context, state) {
                    return SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(20, 24, 20, context.viewPadding.bottom + 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AuthStepHeading(
                            title: l10n.authOtpTitle,
                            subtitle: l10n.authOtpSubtitle(displayPhone),
                          ),
                          const Gap(AppGaps.xl),
                          AuthOtpInput(
                            controller: _otpController,
                            length: state.codeLength,
                            hasError: state.hasError,
                            onChanged: (value) => context.read<AuthOtpCubit>().onCodeChanged(value),
                          ),
                          if (state.hasError) ...[
                            const Gap(AppGaps.md),
                            AuthFieldError(message: state.errorMessage ?? l10n.authOtpErrorInvalid),
                          ],
                          const Gap(AppGaps.xl),
                          AuthPrimaryButton(
                            label: l10n.authConfirm,
                            isLoading: state.isSubmitting,
                            onTap: _onConfirm,
                          ),
                          const Gap(AppGaps.xl),
                          AuthResendCodeButton(
                            canResend: state.canResend,
                            formattedCountdown: state.formattedCountdown,
                            onResendTap: _onResend,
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
