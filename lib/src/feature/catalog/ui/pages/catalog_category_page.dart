import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/bottom_sheet/filter_bottom_sheet.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/presentation/widgets/dialogs/app_toaster.dart';
import 'package:sartoria/src/core/presentation/widgets/indicators/smart_refresh.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/catalog/bloc/catalog_category_cubit.dart';
import 'package:sartoria/src/feature/catalog/ui/widgets/catalog_category_header.dart';
import 'package:sartoria/src/feature/catalog/ui/widgets/catalog_category_toolbar.dart';
import 'package:sartoria/src/feature/catalog/ui/widgets/catalog_editorial_banner.dart';
import 'package:sartoria/src/feature/catalog/ui/widgets/catalog_product_grid.dart';
import 'package:sartoria/src/feature/catalog/ui/widgets/catalog_section_tabs.dart';

@RoutePage()
class CatalogCategoryPage extends StatelessWidget implements AutoRouteWrapper {
  const CatalogCategoryPage({
    required this.categoryId,
    required this.categoryTitle,
    this.section = 'women',
    super.key,
  });

  final String categoryId;
  final String categoryTitle;
  final String section;

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => CatalogCategoryCubit(
            repository: context.repository.catalogRepository,
            favoriteRepository: context.repository.favoriteRepository,
            categoryId: categoryId,
            section: section,
          )..loadProducts(),
        ),
      ],
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return _CatalogCategoryContent(categoryTitle: categoryTitle);
  }
}

class _CatalogCategoryContent extends StatelessWidget {
  const _CatalogCategoryContent({required this.categoryTitle});

  final String categoryTitle;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CatalogCategoryHeader(
                title: categoryTitle,
                onBackTap: () => context.router.maybePop(),
                onFilterTap: () async {
                  final cubit = context.read<CatalogCategoryCubit>();
                  final count = cubit.state.data?['total_count'] as int? ?? 0;
                  final applied = await FilterBottomSheet.show(
                    context,
                    initialFilters: cubit.state.activeFilters,
                    resultsCount: count,
                  );
                  if (applied == null || !context.mounted) return;
                  await cubit.applyFilters(applied);
                },
              ),
              Expanded(
                child: BlocConsumer<CatalogCategoryCubit, CatalogCategoryState>(
                  listenWhen: (prev, curr) =>
                      curr.actionErrorMessage != null &&
                      curr.actionErrorMessage != prev.actionErrorMessage,
                  listener: (context, state) {
                    final message = state.actionErrorMessage;
                    if (message == null || message.isEmpty) return;
                    HapticFeedback.lightImpact();
                    AppToaster.showError(context, message: message);
                    context.read<CatalogCategoryCubit>().clearActionError();
                  },
                  builder: (context, state) {
                    final data = state.data;

                    if (data == null) {
                      if (state.failureMessage != null) {
                        return _CategoryFailureView(
                          message: state.failureMessage!,
                          onRetry: () => context.read<CatalogCategoryCubit>().loadProducts(),
                        );
                      }
                      return const Center(child: CupertinoActivityIndicator());
                    }

                    final subFilters = _extractMapList(data['sub_filters']);
                    final products = _extractMapList(data['products']);
                    final totalCount = data['total_count'] as int? ?? products.length;
                    final editorialBanner = data['editorial_banner'] as Map<String, dynamic>?;

                    final splitIndex = state.isTwoColumns ? 2 : 1;
                    final firstBatch = editorialBanner != null && products.length > splitIndex
                        ? products.sublist(0, splitIndex)
                        : products;
                    final secondBatch = editorialBanner != null && products.length > splitIndex
                        ? products.sublist(splitIndex)
                        : const <Map<String, dynamic>>[];

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CatalogSectionTabs(
                          tabs: subFilters,
                          selectedSectionId: state.selectedSubFilter,
                          onSectionSelected: (filterId) =>
                              context.read<CatalogCategoryCubit>().selectSubFilter(filterId),
                        ),
                        Expanded(
                          child: SmartRefresh(
                            onRefresh: () => context.read<CatalogCategoryCubit>().loadProducts(),
                            child: SingleChildScrollView(
                              padding: EdgeInsets.only(bottom: context.viewPadding.bottom + 32),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CatalogCategoryToolbar(
                                    totalCount: totalCount,
                                    isTwoColumns: state.isTwoColumns,
                                    onColumnModeChanged: (isTwo) => context
                                        .read<CatalogCategoryCubit>()
                                        .setTwoColumns(isTwoColumns: isTwo),
                                  ),
                                  if (products.isEmpty)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 64,
                                      ),
                                      child: Center(
                                        child: Text(
                                          context.localized.catalogEmptyCategory,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            color: AppColors.homeTextSecondary,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                    )
                                  else ...[
                                    CatalogProductGrid(
                                      products: firstBatch,
                                      isTwoColumns: state.isTwoColumns,
                                      favoriteIds: state.favoriteIds,
                                      onProductTap: (product) => context.router.push(
                                        ProductDetailRoute(
                                          productId: '${product['id'] ?? 'product'}',
                                          initialProduct: product,
                                        ),
                                      ),
                                      onFavoriteTap: (id) =>
                                          context.read<CatalogCategoryCubit>().toggleFavorite(id),
                                    ),
                                    if (editorialBanner != null) ...[
                                      const Gap(20),
                                      CatalogEditorialBanner(
                                        banner: editorialBanner,
                                        onTap: () => context.router.push(
                                          PhotoshootRoute(
                                            shootId:
                                                '${editorialBanner['id'] ?? 'demo-collection'}',
                                            initialShoot: editorialBanner,
                                          ),
                                        ),
                                      ),
                                    ],
                                    if (secondBatch.isNotEmpty) ...[
                                      const Gap(20),
                                      CatalogProductGrid(
                                        products: secondBatch,
                                        isTwoColumns: state.isTwoColumns,
                                        favoriteIds: state.favoriteIds,
                                        onProductTap: (product) => context.router.push(
                                          ProductDetailRoute(
                                            productId: '${product['id'] ?? 'product'}',
                                            initialProduct: product,
                                          ),
                                        ),
                                        onFavoriteTap: (id) =>
                                            context.read<CatalogCategoryCubit>().toggleFavorite(id),
                                      ),
                                    ],
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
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

  List<Map<String, dynamic>> _extractMapList(Object? raw) {
    if (raw is! List) return const [];
    return raw.whereType<Map<String, dynamic>>().toList();
  }
}

class _CategoryFailureView extends StatelessWidget {
  const _CategoryFailureView({required this.message, required this.onRetry});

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
