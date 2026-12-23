import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/bottom_sheet/filter_bottom_sheet.dart';
import 'package:sartoria/src/core/presentation/widgets/indicators/smart_refresh.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/home/bloc/home_sale_cubit.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_failure_view.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_sale_banner.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_sale_header.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_sale_product_card.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_search_category_tabs.dart';

@RoutePage()
class HomeSalePage extends StatelessWidget implements AutoRouteWrapper {
  const HomeSalePage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              HomeSaleCubit(repository: context.repository.homeRepository)..loadSale(),
        ),
      ],
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return const _HomeSaleContent();
  }
}

class _HomeSaleContent extends StatelessWidget {
  const _HomeSaleContent();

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
              HomeSaleHeader(
                onBackTap: () => context.router.maybePop(),
                onFilterTap: () {
                  final products =
                      context.read<HomeSaleCubit>().state.data?['products'] as List<dynamic>?;
                  FilterBottomSheet.show(context, resultsCount: products?.length ?? 12);
                },
              ),
              Expanded(
                child: BlocBuilder<HomeSaleCubit, HomeSaleState>(
                  builder: (context, state) {
                    final data = state.data;

                    if (data == null) {
                      return state.maybeWhen(
                        failure: (message, _, _) => HomeFailureView(
                          message: message,
                          onRetry: () => context.read<HomeSaleCubit>().loadSale(),
                        ),
                        orElse: () => const Center(child: CupertinoActivityIndicator()),
                      );
                    }

                    final filters = _extractMapList(data['filters']);
                    final banner =
                        data['banner'] as Map<String, dynamic>? ?? const <String, dynamic>{};
                    final products = _extractMapList(data['products']);

                    return SmartRefresh(
                      onRefresh: () => context.read<HomeSaleCubit>().loadSale(),
                      child: SingleChildScrollView(
                        padding: EdgeInsets.only(bottom: context.viewPadding.bottom + 32),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Gap(4),
                            HomeSearchCategoryTabs(
                              categories: filters,
                              selectedCategoryId: state.selectedFilter,
                              onCategorySelected: (filterId) =>
                                  context.read<HomeSaleCubit>().selectFilter(filterId),
                            ),
                            const Gap(16),
                            HomeSaleBanner(banner: banner, onTap: () {}),
                            const Gap(18),
                            if (products.isEmpty)
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
                                child: Center(
                                  child: Text(
                                    context.localized.saleEmptyResults,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: AppColors.homeTextSecondary,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              )
                            else
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                itemCount: products.length,
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 20,
                                  crossAxisSpacing: 12,
                                  childAspectRatio: 0.58,
                                ),
                                itemBuilder: (_, index) {
                                  final item = products[index];
                                  return HomeSaleProductCard(
                                    product: item,
                                    onTap: () => context.router.push(
                                      ProductDetailRoute(
                                        productId: '${item['id'] ?? 'product'}',
                                        initialProduct: item,
                                      ),
                                    ),
                                  );
                                },
                              ),
                          ],
                        ),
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

  List<Map<String, dynamic>> _extractMapList(Object? raw) {
    if (raw is! List) return const [];
    return raw.whereType<Map<String, dynamic>>().toList();
  }
}
