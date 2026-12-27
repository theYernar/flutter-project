import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/auth/bloc/auth_otp_cubit.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_field_error.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_labeled_field.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_primary_button.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_step_heading.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/kz_phone_input_formatter.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_change_phone_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class ProfileChangePhonePage extends StatelessWidget {
  const ProfileChangePhonePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProfileChangePhoneCubit(repository: context.repository.profileRepository),
      child: const _ProfileChangePhoneContent(),
    );
  }
}

class _ProfileChangePhoneContent extends StatefulWidget {
  const _ProfileChangePhoneContent();

  @override
  State<_ProfileChangePhoneContent> createState() => _ProfileChangePhoneContentState();
}

class _ProfileChangePhoneContentState extends State<_ProfileChangePhoneContent> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _onGetCode() async {
    final cubit = context.read<ProfileChangePhoneCubit>();
    final response = await cubit.sendCode();
    if (!mounted) return;
    if (response == null) {
      HapticFeedback.lightImpact();
      return;
    }

    context.focusScope.unfocus();
    final confirmedPhone = await context.router.push<String>(
      ProfileChangePhoneOtpRoute(
        phone: cubit.state.formattedPhone,
        initialResendSeconds: response.resendIn ?? AuthOtpCubit.resendDurationSeconds,
        codeLength: response.codeLength ?? AuthOtpCubit.defaultCodeLength,
      ),
    );
    if (confirmedPhone == null || confirmedPhone.isEmpty || !mounted) return;
    context.router.maybePop<String>(confirmedPhone);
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
                            title: l10n.profileNewPhoneHeading,
                            subtitle: l10n.profileNewPhoneSubtitle,
                          ),
                          const Gap(AppGaps.xl),
                          AuthLabeledField(
                            label: l10n.authPhoneLabel,
                            controller: _phoneController,
                            leadingPrefix: '+7 ',
                            hintText: '··· ··· ·· ··',
                            hasError: state.hasPhoneError,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.done,
                            inputFormatters: const [KzPhoneInputFormatter()],
                            onChanged: (value) =>
                                context.read<ProfileChangePhoneCubit>().onDigitsChanged(value),
                            onSubmitted: _onGetCode,
                          ),
                          if (state.hasPhoneError) ...[
                            const Gap(10),
                            AuthFieldError(
                              message: state.errorMessage ?? l10n.authPhoneErrorIncomplete,
                            ),
                          ],
                          const Gap(AppGaps.xl),
                          AuthPrimaryButton(
                            label: l10n.profileGetCode,
                            isLoading: state.isSubmitting,
                            onTap: _onGetCode,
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
