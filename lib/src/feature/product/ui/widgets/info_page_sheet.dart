import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/product/bloc/info_page_cubit.dart';

class InfoPageSheet extends StatelessWidget {
  const InfoPageSheet({required this.slug, this.fallbackTitle = '', super.key});

  final String slug;
  final String fallbackTitle;

  static Future<void> show(
    BuildContext context, {
    required String slug,
    String fallbackTitle = '',
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.homeBg,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => BlocProvider(
        create: (sheetContext) =>
            InfoPageCubit(repository: sheetContext.repository.productRepository)..loadPage(slug),
        child: InfoPageSheet(slug: slug, fallbackTitle: fallbackTitle),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InfoPageCubit, InfoPageState>(
      builder: (context, state) {
        final title = state.maybeWhen(
          success: (page) => (page.title?.isNotEmpty == true) ? page.title! : fallbackTitle,
          orElse: () => fallbackTitle,
        );

        return Padding(
          padding: EdgeInsets.fromLTRB(16, 10, 16, context.viewPadding.bottom + 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.homeSearchChipBorder,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const Gap(14),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.homeTextPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  BouncyButton(
                    onTap: () => Navigator.of(context).pop(),
                    child: const SizedBox(
                      width: 36,
                      height: 36,
                      child: Center(
                        child: Icon(
                          Icons.close_rounded,
                          color: AppColors.homeTextPrimary,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Gap(14),
              state.maybeWhen(
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: Center(child: CupertinoActivityIndicator()),
                ),
                success: (page) => ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: context.screenSize.height * 0.55),
                  child: SingleChildScrollView(
                    child: Text(
                      page.body ?? '',
                      style: const TextStyle(
                        color: AppColors.homeTextPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
                failure: (message) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.saleAccent, fontSize: 14),
                      ),
                      const Gap(14),
                      AppPrimaryButton(
                        label: context.localized.commonRetry,
                        onPressed: () => context.read<InfoPageCubit>().loadPage(slug),
                      ),
                    ],
                  ),
                ),
                orElse: () => const SizedBox.shrink(),
              ),
            ],
          ),
        );
      },
    );
  }
}
