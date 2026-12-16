import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/home/bloc/home_search_cubit.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_recent_searches_section.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_recently_viewed_section.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_search_bar.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_search_category_tabs.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_search_results_grid.dart';

@RoutePage()
class HomeSearchPage extends StatelessWidget {
  const HomeSearchPage({this.initialCategory = 'women', super.key});

  final String initialCategory;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          HomeSearchCubit(repository: context.repository.homeRepository)
            ..loadInitial(category: initialCategory),
      child: const _HomeSearchContent(),
    );
  }
}

class _HomeSearchContent extends StatefulWidget {
  const _HomeSearchContent();

  @override
  State<_HomeSearchContent> createState() => _HomeSearchContentState();
}

class _HomeSearchContentState extends State<_HomeSearchContent> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  void _applyQuery(String query) {
    _searchController
      ..text = query
      ..selection = TextSelection.collapsed(offset: query.length);
    context.read<HomeSearchCubit>().submitQuery(query);
  }

  void _clearQuery() {
    _searchController.clear();
    context.read<HomeSearchCubit>().onQueryChanged('');
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: BlocBuilder<HomeSearchCubit, HomeSearchState>(
            builder: (context, state) {
              final hasQuery = state.query.trim().isNotEmpty;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HomeSearchBar(
                    controller: _searchController,
                    focusNode: _focusNode,
                    hasText: state.query.isNotEmpty,
                    onBackTap: () => context.router.maybePop(),
                    onChanged: (value) => context.read<HomeSearchCubit>().onQueryChanged(value),
                    onSubmitted: (value) => context.read<HomeSearchCubit>().submitQuery(value),
                    onClearTap: _clearQuery,
                    onCameraTap: () {},
                  ),
                  const Gap(4),
                  HomeSearchCategoryTabs(
                    categories: state.categories,
                    selectedCategoryId: state.selectedCategory,
                    onCategorySelected: (id) => context.read<HomeSearchCubit>().selectCategory(id),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.only(top: 24, bottom: context.viewPadding.bottom + 32),
                      child: hasQuery
                          ? HomeSearchResultsGrid(
                              products: state.results,
                              onProductTap: (product) => context.router.push(
                                ProductDetailRoute(
                                  productId: '${product['id'] ?? 'product'}',
                                  initialProduct: product,
                                ),
                              ),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                HomeRecentSearchesSection(
                                  queries: state.recentQueries,
                                  onQueryTap: _applyQuery,
                                  onClearTap: () =>
                                      context.read<HomeSearchCubit>().clearRecentQueries(),
                                ),
                                if (state.recentQueries.isNotEmpty) const Gap(28),
                                HomeRecentlyViewedSection(
                                  products: state.recentlyViewed,
                                  onProductTap: (product) => context.router.push(
                                    ProductDetailRoute(
                                      productId: '${product['id'] ?? 'product'}',
                                      initialProduct: product,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),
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
