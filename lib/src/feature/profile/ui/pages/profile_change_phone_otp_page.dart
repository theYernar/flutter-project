import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_field_error.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_otp_input.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_primary_button.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_resend_code_button.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_step_heading.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_change_phone_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class ProfileChangePhoneOtpPage extends StatelessWidget {
  const ProfileChangePhoneOtpPage({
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
      create: (context) => ProfileChangePhoneCubit(
        repository: context.repository.profileRepository,
        initialSeconds: initialResendSeconds,
        codeLength: codeLength,
      )..startCountdown(initialResendSeconds),
      child: _ProfileChangePhoneOtpContent(phone: phone),
    );
  }
}

class _ProfileChangePhoneOtpContent extends StatefulWidget {
  const _ProfileChangePhoneOtpContent({required this.phone});

  final String phone;

  @override
  State<_ProfileChangePhoneOtpContent> createState() => _ProfileChangePhoneOtpContentState();
}

class _ProfileChangePhoneOtpContentState extends State<_ProfileChangePhoneOtpContent> {
  final TextEditingController _otpController = TextEditingController();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _onConfirm() async {
    final cubit = context.read<ProfileChangePhoneCubit>();
    final confirmedPhone = await cubit.verifyCode(phone: widget.phone);
    if (!mounted) return;
    if (confirmedPhone == null) {
      HapticFeedback.lightImpact();
      return;
    }

    context.focusScope.unfocus();
    context.router.maybePop<String>(confirmedPhone);
  }

  void _onResend() {
    _otpController.clear();
    context.read<ProfileChangePhoneCubit>().resendCode(phone: widget.phone);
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
              ProfileSubpageHeader(
                title: l10n.profileNewPhoneTitle,
                onBackTap: () => context.router.maybePop(),
              ),
              Expanded(
                child: BlocBuilder<ProfileChangePhoneCubit, ProfileChangePhoneState>(
                  builder: (context, state) {
                    return SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(20, 20, 20, context.viewPadding.bottom + 24),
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
                            hasError: state.hasCodeError,
                            onChanged: (value) =>
                                context.read<ProfileChangePhoneCubit>().onCodeChanged(value),
                            onCompleted: (_) => _onConfirm(),
                          ),
                          if (state.hasCodeError) ...[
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
