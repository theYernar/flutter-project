import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/auth/bloc/auth_phone_cubit.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_field_error.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_header.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_labeled_field.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_primary_button.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_step_heading.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/kz_phone_input_formatter.dart';

@RoutePage()
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => AuthPhoneCubit(), child: const _LoginPageContent());
  }
}

class _LoginPageContent extends StatefulWidget {
  const _LoginPageContent();

  @override
  State<_LoginPageContent> createState() => _LoginPageContentState();
}

class _LoginPageContentState extends State<_LoginPageContent> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _onContinue() {
    final cubit = context.read<AuthPhoneCubit>();
    if (!cubit.validateAndSubmit()) {
      HapticFeedback.lightImpact();
      return;
    }

    context.focusScope.unfocus();
    context.router.push(AuthOtpRoute(phone: cubit.state.formattedPhone));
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
                    return SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(20, 24, 20, context.viewPadding.bottom + 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AuthStepHeading(
                            title: l10n.authPhoneTitle,
                            subtitle: l10n.authPhoneSubtitle,
                          ),
                          const Gap(AppGaps.xl),
                          AuthLabeledField(
                            label: l10n.authPhoneLabel,
                            controller: _phoneController,
                            leadingPrefix: '+7 ',
                            hintText: '··· ··· ·· ··',
                            hasError: state.hasError,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.done,
                            inputFormatters: const [KzPhoneInputFormatter()],
                            onChanged: (value) =>
                                context.read<AuthPhoneCubit>().onDigitsChanged(value),
                            onSubmitted: _onContinue,
                          ),
                          if (state.hasError) ...[
                            const Gap(10),
                            AuthFieldError(message: l10n.authPhoneErrorIncomplete),
                          ],
                          const Gap(AppGaps.xl),
                          AuthPrimaryButton(label: l10n.authContinue, onTap: _onContinue),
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
