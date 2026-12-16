import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/selection/bloc/selection_cubit.dart';
import 'package:sartoria/src/feature/selection/ui/widgets/selection_added_toast.dart';
import 'package:sartoria/src/feature/selection/ui/widgets/selection_garment_strip.dart';
import 'package:sartoria/src/feature/selection/ui/widgets/selection_header.dart';
import 'package:sartoria/src/feature/selection/ui/widgets/selection_onboarding_view.dart';
import 'package:sartoria/src/feature/selection/ui/widgets/selection_product_row.dart';
import 'package:sartoria/src/feature/selection/ui/widgets/selection_size_section.dart';
import 'package:sartoria/src/feature/selection/ui/widgets/selection_try_on_card.dart';

@RoutePage()
class SelectionPage extends StatelessWidget {
  const SelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SelectionCubit(repository: context.repository.selectionRepository)..loadSelection(),
      child: const _SelectionPageContent(),
    );
  }
}

class _SelectionPageContent extends StatelessWidget {
  const _SelectionPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: BlocBuilder<SelectionCubit, SelectionState>(
          builder: (context, state) {
            final cubit = context.read<SelectionCubit>();
            final toastText = state.hasToast
                ? l10n.selectionAddedToast(state.toastSize!, state.toastTitle!)
                : '';
            final bottomBarInset = context.mediaQuery.padding.bottom;
            final toastBottom =
                (bottomBarInset > context.viewPadding.bottom + 96
                    ? bottomBarInset
                    : context.viewPadding.bottom + 104) +
                12;

            return Stack(
              children: [
                SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      SelectionHeader(
                        showRetakeAction: state.hasLoaded && state.hasLook,
                        onRetakeTap: cubit.resetToOnboarding,
                      ),
                      if (!state.hasLoaded && state.isLoading)
                        const Expanded(
                          child: Center(
                            child: CircularProgressIndicator(color: AppColors.brandBrown),
                          ),
                        )
                      else if (!state.hasLoaded && state.failureMessage != null)
                        Expanded(
                          child: _SelectionFailureView(
                            message: state.failureMessage!,
                            onRetry: cubit.loadSelection,
                          ),
                        )
                      else if (!state.hasLook)
                        Expanded(
                          child: SelectionOnboardingView(
                            imageUrl: state.onboardingImageUrl,
                            onCreateLookTap: cubit.createMyLook,
                            onTryOnModelTap: cubit.tryOnModel,
                          ),
                        )
                      else
                        Expanded(child: _SelectionFittingRoomView(state: state)),
                    ],
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: toastBottom,
                  child: SelectionAddedToast(visible: state.hasToast, message: toastText),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SelectionFittingRoomView extends StatelessWidget {
  const _SelectionFittingRoomView({required this.state});

  final SelectionState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SelectionCubit>();
    final garment = state.selectedGarment;
    if (garment == null) return const SizedBox.shrink();

    final imageUrl = '${garment['image_url'] ?? ''}';
    final title = '${garment['title'] ?? ''}';
    final price = (garment['price'] as num?) ?? 0;
    final currency = '${garment['currency'] ?? '₸'}';
    final sizes = (garment['sizes'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();

    void openProductDetail() {
      context.router.push(
        ProductDetailRoute(
          productId: '${garment['product_id'] ?? garment['id'] ?? ''}',
          initialProduct: garment,
        ),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 4, 16, context.viewPadding.bottom + 116),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SelectionTryOnCard(
            imageUrl: imageUrl,
            isAiMode: state.isAiMode,
            isSaved: state.isCurrentSaved,
            overlay: state.overlay,
            onSaveTap: cubit.toggleSaveLook,
            onShareTap: () {},
            onImageTap: openProductDetail,
          ),
          const Gap(16),
          SelectionProductRow(
            title: title,
            price: price,
            currency: currency,
            selectedSize: state.selectedSize,
            isInCart: state.isCurrentInCart,
            onProductTap: openProductDetail,
            onAddToCartTap: cubit.addCurrentToCart,
          ),
          const Gap(18),
          SelectionSizeSection(
            sizes: sizes,
            selectedSize: state.selectedSize,
            recommendedSize: state.recommendedSize,
            onSizeSelected: cubit.selectSize,
          ),
          const Gap(18),
          SelectionGarmentStrip(
            garments: state.garments,
            selectedGarmentId: state.selectedGarmentId,
            onGarmentSelected: cubit.selectGarment,
            onFromCatalogTap: () => AutoTabsRouter.of(context).setActiveIndex(0),
          ),
        ],
      ),
    );
  }
}

class _SelectionFailureView extends StatelessWidget {
  const _SelectionFailureView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Gap(16),
            AppPrimaryButton(label: context.localized.commonRetry, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
