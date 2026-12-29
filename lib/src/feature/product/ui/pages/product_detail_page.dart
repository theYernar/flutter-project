import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/presentation/widgets/dialogs/app_toaster.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/auth/model/app_settings_dto.dart';
import 'package:sartoria/src/feature/product/bloc/product_detail_cubit.dart';
import 'package:sartoria/src/feature/product/ui/widgets/info_page_sheet.dart';
import 'package:sartoria/src/feature/product/ui/widgets/product_added_to_cart_sheet.dart';
import 'package:sartoria/src/feature/product/ui/widgets/product_expanded_bars.dart';
import 'package:sartoria/src/feature/product/ui/widgets/product_expanded_details.dart';
import 'package:sartoria/src/feature/product/ui/widgets/product_gallery_header.dart';
import 'package:sartoria/src/feature/product/ui/widgets/product_summary_section.dart';

@RoutePage()
class ProductDetailPage extends StatelessWidget implements AutoRouteWrapper {
  const ProductDetailPage({required this.productId, this.initialProduct, super.key});

  final String productId;
  final Map<String, dynamic>? initialProduct;

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ProductDetailCubit(
            repository: context.repository.productRepository,
            cartRepository: context.repository.cartRepository,
            favoriteRepository: context.repository.favoriteRepository,
          )..loadProduct(productId: productId, initialProduct: initialProduct),
        ),
      ],
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return _ProductDetailContent(productId: productId, initialProduct: initialProduct);
  }
}

class _ProductDetailContent extends StatelessWidget {
  const _ProductDetailContent({required this.productId, this.initialProduct});

  final String productId;
  final Map<String, dynamic>? initialProduct;

  Future<void> _handleAddToCart(BuildContext context, ProductDetailState state) async {
    final data = state.data;
    if (data == null) return;

    final cubit = context.read<ProductDetailCubit>();
    final added = await cubit.addToCart();
    if (!added || !context.mounted) return;
    final updatedCartCount = cubit.state.cartCount;

    final colors = (data['colors'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final activeColor = colors.firstWhere(
      (c) => c['id'] == state.selectedColorId,
      orElse: () => colors.isNotEmpty ? colors.first : const <String, dynamic>{},
    );
    final images = (data['images'] as List<dynamic>? ?? const []).map((e) => '$e').toList();
    final wearWith = (data['wear_with'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();

    ProductAddedToCartSheet.show(
      context,
      title: '${data['title'] ?? ''}',
      colorName: '${activeColor['name'] ?? ''}',
      size: state.selectedSize,
      price: data['price'] as num? ?? 0,
      currency: '${data['currency'] ?? '₸'}',
      imageUrl: images.isNotEmpty ? images.first : '',
      cartCount: updatedCartCount,
      wearWith: wearWith,
      onGoToCart: () => context.router.navigate(const LauncherRoute(children: [CartRoute()])),
      onRecommendationTap: (item) => context.router.push(
        ProductDetailRoute(productId: '${item['id'] ?? 'recommended'}', initialProduct: item),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final expandedHeight = (context.screenSize.height * 0.52).clamp(380.0, 500.0);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: BlocConsumer<ProductDetailCubit, ProductDetailState>(
          listenWhen: (prev, curr) =>
              curr.actionErrorMessage != null && curr.actionErrorMessage != prev.actionErrorMessage,
          listener: (context, state) {
            final message = state.actionErrorMessage;
            if (message == null || message.isEmpty) return;
            HapticFeedback.lightImpact();
            AppToaster.showError(context, message: message);
            context.read<ProductDetailCubit>().clearActionError();
          },
          builder: (context, state) {
            final data = state.data;

            if (data == null) {
              if (state.failureMessage != null) {
                return _ProductFailureView(
                  message: state.failureMessage!,
                  onRetry: () => context.read<ProductDetailCubit>().loadProduct(
                    productId: productId,
                    initialProduct: initialProduct,
                  ),
                );
              }
              return const Center(child: CupertinoActivityIndicator());
            }

            final images = (data['images'] as List<dynamic>? ?? const []).map((e) => '$e').toList();
            final shortTitle = '${data['short_title'] ?? data['title'] ?? ''}';
            final price = data['price'] as num? ?? 0;
            final currency = '${data['currency'] ?? '₸'}';

            return Stack(
              children: [
                CustomScrollView(
                  physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                  slivers: [
                    ProductGalleryHeader(
                      heroTagPrefix: 'product_$productId',
                      images: images,
                      title: shortTitle,
                      expandedHeight: expandedHeight,
                      isFavorite: state.isFavorite,
                      onBackTap: () => context.router.maybePop(),
                      onShareTap: () {},
                      onFavoriteTap: () => context.read<ProductDetailCubit>().toggleFavorite(),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: context.viewPadding.bottom + 92),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ProductSummarySection(
                              data: data,
                              selectedColorId: state.selectedColorId,
                              selectedSize: state.selectedSize,
                              onColorSelected: (colorId) =>
                                  context.read<ProductDetailCubit>().selectColor(colorId),
                              onSizeSelected: (size) =>
                                  context.read<ProductDetailCubit>().selectSize(size),
                              onSizeGuideTap: () {
                                final slug =
                                    context.repository.authRepository.cachedSettings?.pageSlug(
                                      'size-guide',
                                    ) ??
                                    'size-guide';
                                InfoPageSheet.show(
                                  context,
                                  slug: slug,
                                  fallbackTitle: context.localized.productSizeGuide,
                                );
                              },
                              onTryAiTap: () {},
                            ),
                            const Gap(8),
                            ProductExpandedDetails(data: data),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: context.viewPadding.bottom + 14,
                  child: ProductStickyCartBar(
                    price: price,
                    currency: currency,
                    isLoading: state.isAddingToCart,
                    onAddToCartTap: () => _handleAddToCart(context, state),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ProductFailureView extends StatelessWidget {
  const _ProductFailureView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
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
      ),
    );
  }
}
