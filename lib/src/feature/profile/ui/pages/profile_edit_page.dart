import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_field_error.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_labeled_field.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_edit_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/dd_mm_yyyy_input_formatter.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_phone_display_field.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_saved_banner.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_sticky_pill_button.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class ProfileEditPage extends StatelessWidget {
  const ProfileEditPage({
    this.initialFirstName = '',
    this.initialLastName = '',
    this.initialPhone = '',
    this.initialEmail = '',
    this.initialBirthday = '',
    super.key,
  });

  final String initialFirstName;
  final String initialLastName;
  final String initialPhone;
  final String initialEmail;
  final String initialBirthday;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileEditCubit(
        repository: context.repository.profileRepository,
        firstName: initialFirstName,
        lastName: initialLastName,
        phone: initialPhone,
        email: initialEmail,
        birthday: initialBirthday,
      ),
      child: _ProfileEditContent(
        initialFirstName: initialFirstName,
        initialLastName: initialLastName,
        initialEmail: initialEmail,
        initialBirthday: initialBirthday,
      ),
    );
  }
}

class _ProfileEditContent extends StatefulWidget {
  const _ProfileEditContent({
    required this.initialFirstName,
    required this.initialLastName,
    required this.initialEmail,
    required this.initialBirthday,
  });

  final String initialFirstName;
  final String initialLastName;
  final String initialEmail;
  final String initialBirthday;

  @override
  State<_ProfileEditContent> createState() => _ProfileEditContentState();
}

class _ProfileEditContentState extends State<_ProfileEditContent> {
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _birthdayController;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController(text: widget.initialFirstName);
    _lastNameController = TextEditingController(text: widget.initialLastName);
    _emailController = TextEditingController(text: widget.initialEmail);
    _birthdayController = TextEditingController(text: widget.initialBirthday);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _birthdayController.dispose();
    super.dispose();
  }

  Future<void> _onChangePhone() async {
    final updatedPhone = await context.router.push<String>(const ProfileChangePhoneRoute());
    if (updatedPhone == null || updatedPhone.isEmpty || !mounted) return;
    context.read<ProfileEditCubit>().onPhoneUpdated(updatedPhone);
  }

  Future<void> _onSave() async {
    final cubit = context.read<ProfileEditCubit>();
    final saved = await cubit.submitProfile();
    if (!mounted) return;
    if (!saved) {
      HapticFeedback.lightImpact();
      return;
    }

    context.focusScope.unfocus();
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
          child: BlocBuilder<ProfileEditCubit, ProfileEditState>(
            builder: (context, state) {
              final cubit = context.read<ProfileEditCubit>();

              return Column(
                children: [
                  ProfileSubpageHeader(
                    title: l10n.profileMyDataTitle,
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
                          AuthLabeledField(
                            label: l10n.recipientFirstName,
                            controller: _firstNameController,
                            hasError: state.showFirstNameError,
                            keyboardType: TextInputType.name,
                            textCapitalization: TextCapitalization.words,
                            textInputAction: TextInputAction.next,
                            onChanged: cubit.onFirstNameChanged,
                          ),
                          if (state.showFirstNameError) ...[
                            const Gap(10),
                            AuthFieldError(
                              message: state.firstNameErrorMessage ?? l10n.authNameErrorEmpty,
                            ),
                          ],
                          const Gap(AppGaps.md),
                          AuthLabeledField(
                            label: l10n.recipientLastName,
                            controller: _lastNameController,
                            keyboardType: TextInputType.name,
                            textCapitalization: TextCapitalization.words,
                            textInputAction: TextInputAction.next,
                            onChanged: cubit.onLastNameChanged,
                          ),
                          const Gap(AppGaps.md),
                          ProfilePhoneDisplayField(phone: state.phone, onChangeTap: _onChangePhone),
                          const Gap(AppGaps.md),
                          AuthLabeledField(
                            label: l10n.profileEmailLabel,
                            controller: _emailController,
                            hasError: state.showEmailError,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            onChanged: cubit.onEmailChanged,
                          ),
                          if (state.showEmailError) ...[
                            const Gap(10),
                            AuthFieldError(
                              message: state.emailErrorMessage ?? l10n.profileEmailErrorInvalid,
                            ),
                          ],
                          const Gap(AppGaps.md),
                          AuthLabeledField(
                            label: l10n.profileBirthdayLabel,
                            controller: _birthdayController,
                            hintText: l10n.profileBirthdayHint,
                            hasError: state.birthdayErrorMessage != null,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            inputFormatters: const [DdMmYyyyInputFormatter()],
                            onChanged: cubit.onBirthdayChanged,
                            onSubmitted: _onSave,
                          ),
                          if (state.birthdayErrorMessage != null) ...[
                            const Gap(10),
                            AuthFieldError(message: state.birthdayErrorMessage!),
                          ] else if (state.birthday.trim().isEmpty) ...[
                            const Gap(6),
                            Text(
                              l10n.profileBirthdayBonusHint,
                              style: AppTextStyles.fs13w400.copyWith(
                                color: AppColors.homeTextSecondary,
                              ),
                            ),
                          ],
                          if (state.submitErrorMessage != null) ...[
                            const Gap(12),
                            AuthFieldError(message: state.submitErrorMessage!),
                          ],
                        ],
                      ),
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: state.showSavedBanner
                        ? ProfileSavedBanner(
                            key: const ValueKey('saved'),
                            message: l10n.profileDataSaved,
                          )
                        : const SizedBox.shrink(key: ValueKey('empty')),
                  ),
                  ProfileStickyPillButton(
                    label: l10n.checkoutSave,
                    isLoading: state.isSubmitting,
                    onTap: _onSave,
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
