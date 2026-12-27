import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/presentation/widgets/indicators/smart_refresh.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_field_error.dart';
import 'package:sartoria/src/feature/cart/bloc/cart_cubit.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/cart_empty_view.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/cart_header.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/cart_item_card.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/cart_promo_row.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/cart_promo_sheet.dart';
import 'package:sartoria/src/feature/cart/ui/widgets/cart_summary_section.dart';
import 'package:sartoria/src/feature/favorite/ui/widgets/favorite_size_picker_sheet.dart';

@RoutePage()
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CartCubit(repository: context.repository.cartRepository)..loadCart(),
      child: const _CartPageContent(),
    );
  }
}

class _CartPageContent extends StatelessWidget {
  const _CartPageContent();

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: BlocListener<AppBloc, AppState>(
            listenWhen: (prev, curr) => (prev is AppAuthenticated) != (curr is AppAuthenticated),
            listener: (context, _) => context.read<CartCubit>().loadCart(),
            child: BlocBuilder<CartCubit, CartState>(
              builder: (context, state) {
                final cubit = context.read<CartCubit>();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CartHeader(totalQuantity: state.hasLoaded ? state.totalQuantity : 0),
                    if (state.hasLoaded && state.failureMessage != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                        child: AuthFieldError(message: state.failureMessage!),
                      ),
                    if (!state.hasLoaded && state.isLoading)
                      const Expanded(child: Center(child: CupertinoActivityIndicator()))
                    else if (!state.hasLoaded && state.failureMessage != null)
                      Expanded(
                        child: _CartFailureView(
                          message: state.failureMessage!,
                          onRetry: cubit.loadCart,
                        ),
                      )
                    else if (state.items.isEmpty)
                      Expanded(
                        child: SmartRefresh(
                          onRefresh: cubit.loadCart,
                          child: CartEmptyView(
                            fromFavorites: state.fromFavorites,
                            onGoToCatalog: () => AutoTabsRouter.of(context).setActiveIndex(0),
                            onProductTap: (item) => context.router.push(
                              ProductDetailRoute(
                                productId: '${item['product_id'] ?? item['id'] ?? ''}',
                                initialProduct: item,
                              ),
                            ),
                          ),
                        ),
                      )
                    else
                      Expanded(
                        child: SmartRefresh(
                          onRefresh: cubit.loadCart,
                          child: _CartFilledView(state: state),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _CartFilledView extends StatelessWidget {
  const _CartFilledView({required this.state});

  final CartState state;

  Future<void> _onSelectSize(BuildContext context, Map<String, dynamic> item) async {
    final cubit = context.read<CartCubit>();
    final id = '${item['id'] ?? ''}';
    final selectedSize = await FavoriteSizePickerSheet.show(context, item: item);
    if (selectedSize == null || !context.mounted) return;
    cubit.updateSize(id, selectedSize);
  }

  Future<void> _onOpenPromo(BuildContext context) async {
    final cubit = context.read<CartCubit>();
    final code = await CartPromoSheet.show(context, initialCode: state.promoCode);
    if (code == null || !context.mounted) return;
    cubit.applyPromoCode(code);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CartCubit>();

    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: context.viewPadding.bottom + 116),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < state.items.length; i++) ...[
            if (i > 0)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
              ),
            CartItemCard(
              item: state.items[i],
              onProductTap: () {
                final item = state.items[i];
                context.router.push(
                  ProductDetailRoute(
                    productId: '${item['product_id'] ?? item['id'] ?? ''}',
                    initialProduct: item,
                  ),
                );
              },
              onRemoveTap: () => cubit.removeItem('${state.items[i]['id'] ?? ''}'),
              onSizeTap: () => _onSelectSize(context, state.items[i]),
              onIncrementTap: () => cubit.incrementQuantity('${state.items[i]['id'] ?? ''}'),
              onDecrementTap: () => cubit.decrementQuantity('${state.items[i]['id'] ?? ''}'),
            ),
          ],
          CartPromoRow(
            promoCode: state.promoCode,
            onTap: () => _onOpenPromo(context),
            onClearPromo: cubit.clearPromoCode,
          ),
          CartSummarySection(
            totalQuantity: state.totalQuantity,
            subtotal: state.subtotal,
            discountAmount: state.discountAmount,
            total: state.total,
            currency: state.currency,
            promoCode: state.promoCode,
            onCheckoutTap: () async {
              await context.router.push(
                CheckoutRoute(
                  items: state.items,
                  total: state.total,
                  currency: state.currency,
                  promoCode: state.promoCode,
                ),
              );
              if (!context.mounted) return;
              context.read<CartCubit>().loadCart();
            },
          ),
        ],
      ),
    );
  }
}

class _CartFailureView extends StatelessWidget {
  const _CartFailureView({required this.message, required this.onRetry});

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
