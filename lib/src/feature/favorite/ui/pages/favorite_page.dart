import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/presentation/widgets/dialogs/app_toaster.dart';
import 'package:sartoria/src/core/presentation/widgets/indicators/smart_refresh.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/favorite/bloc/favorite_cubit.dart';
import 'package:sartoria/src/feature/favorite/ui/widgets/favorite_empty_view.dart';
import 'package:sartoria/src/feature/favorite/ui/widgets/favorite_header.dart';
import 'package:sartoria/src/feature/favorite/ui/widgets/favorite_items_grid.dart';
import 'package:sartoria/src/feature/favorite/ui/widgets/favorite_look_card.dart';
import 'package:sartoria/src/feature/favorite/ui/widgets/favorite_size_picker_sheet.dart';
import 'package:sartoria/src/feature/favorite/ui/widgets/favorite_tabs.dart';

@RoutePage()
class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          FavoriteCubit(repository: context.repository.favoriteRepository)..loadFavorites(),
      child: const _FavoritePageContent(),
    );
  }
}

class _FavoritePageContent extends StatelessWidget {
  const _FavoritePageContent();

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
            listener: (context, _) => context.read<FavoriteCubit>().loadFavorites(),
            child: BlocConsumer<FavoriteCubit, FavoriteState>(
              listenWhen: (prev, curr) =>
                  curr.hasLoaded &&
                  curr.failureMessage != null &&
                  curr.failureMessage != prev.failureMessage,
              listener: (context, state) {
                final message = state.failureMessage;
                if (message == null || message.isEmpty) return;
                HapticFeedback.lightImpact();
                AppToaster.showError(context, message: message);
              },
              builder: (context, state) {
                final cubit = context.read<FavoriteCubit>();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FavoriteHeader(
                      showAction: state.hasLoaded && !state.isEmptyAll,
                      isSelectionMode: state.isSelectionMode,
                      selectedCount: state.selectedIds.length,
                      onToggleSelectionMode: cubit.toggleSelectionMode,
                      onRemoveSelected: cubit.removeSelected,
                    ),
                    if (!state.hasLoaded && state.isLoading)
                      const Expanded(child: Center(child: CupertinoActivityIndicator()))
                    else if (!state.hasLoaded && state.failureMessage != null)
                      Expanded(
                        child: _FavoriteFailureView(
                          message: state.failureMessage!,
                          onRetry: cubit.loadFavorites,
                        ),
                      )
                    else if (state.isEmptyAll)
                      Expanded(
                        child: FavoriteEmptyView(
                          onGoToCatalog: () => AutoTabsRouter.of(context).setActiveIndex(0),
                        ),
                      )
                    else ...[
                      FavoriteTabs(
                        selectedTab: state.selectedTab,
                        itemsCount: state.items.length,
                        looksCount: state.looks.length,
                        onTabSelected: cubit.selectTab,
                      ),
                      Expanded(
                        child: SmartRefresh(
                          onRefresh: cubit.loadFavorites,
                          child: state.selectedTab == 'items'
                              ? _ItemsTabContent(state: state)
                              : _LooksTabContent(state: state),
                        ),
                      ),
                    ],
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

class _ItemsTabContent extends StatelessWidget {
  const _ItemsTabContent({required this.state});

  final FavoriteState state;

  @override
  Widget build(BuildContext context) {
    if (state.items.isEmpty) {
      return FavoriteEmptyView(onGoToCatalog: () => AutoTabsRouter.of(context).setActiveIndex(0));
    }

    final cubit = context.read<FavoriteCubit>();

    return SingleChildScrollView(
      padding: EdgeInsets.only(top: 14, bottom: context.viewPadding.bottom + 116),
      child: FavoriteItemsGrid(
        items: state.items,
        priceDropCount: state.priceDropCount,
        isSelectionMode: state.isSelectionMode,
        selectedIds: state.selectedIds,
        unfavoritedIds: state.unfavoritedItemIds,
        onItemTap: (item) {
          final id = '${item['id'] ?? ''}';
          if (state.isSelectionMode) {
            cubit.toggleSelectedId(id);
            return;
          }
          context.router.push(ProductDetailRoute(productId: id, initialProduct: item));
        },
        onHeartTap: (id) {
          if (state.isSelectionMode) {
            cubit.toggleSelectedId(id);
          } else {
            cubit.toggleItemFavorite(id);
          }
        },
        onAddToCartTap: (item) => FavoriteSizePickerSheet.show(context, item: item),
      ),
    );
  }
}

class _LooksTabContent extends StatelessWidget {
  const _LooksTabContent({required this.state});

  final FavoriteState state;

  @override
  Widget build(BuildContext context) {
    if (state.looks.isEmpty) {
      return FavoriteEmptyView(onGoToCatalog: () => AutoTabsRouter.of(context).setActiveIndex(0));
    }

    final cubit = context.read<FavoriteCubit>();

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 14, 16, context.viewPadding.bottom + 116),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.localized.favoriteLooksSubtitle,
            style: const TextStyle(
              color: AppColors.homeActionLink,
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Gap(14),
          for (var i = 0; i < state.looks.length; i++) ...[
            if (i > 0) const Gap(24),
            FavoriteLookCard(
              look: state.looks[i],
              isSelectionMode: state.isSelectionMode,
              isSelected: state.selectedIds.contains('${state.looks[i]['id'] ?? ''}'),
              isFavorite: !state.unfavoritedLookIds.contains('${state.looks[i]['id'] ?? ''}'),
              onHeartTap: () {
                final id = '${state.looks[i]['id'] ?? ''}';
                if (state.isSelectionMode) {
                  cubit.toggleSelectedId(id);
                } else {
                  cubit.toggleLookFavorite(id);
                }
              },
              onBuyLookTap: () {
                final look = state.looks[i];
                final slug = '${look['slug'] ?? look['id'] ?? ''}';
                if (slug.isEmpty) return;
                context.router.push(PhotoshootRoute(shootId: slug));
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _FavoriteFailureView extends StatelessWidget {
  const _FavoriteFailureView({required this.message, required this.onRetry});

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
