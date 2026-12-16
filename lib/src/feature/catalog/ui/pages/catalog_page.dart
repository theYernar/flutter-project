import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/presentation/widgets/indicators/smart_refresh.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/catalog/bloc/catalog_cubit.dart';
import 'package:sartoria/src/feature/catalog/ui/widgets/catalog_category_list.dart';
import 'package:sartoria/src/feature/catalog/ui/widgets/catalog_header.dart';
import 'package:sartoria/src/feature/catalog/ui/widgets/catalog_promo_banner.dart';
import 'package:sartoria/src/feature/catalog/ui/widgets/catalog_section_tabs.dart';

@RoutePage()
class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CatalogCubit(repository: context.repository.catalogRepository)..loadCatalog(),
      child: const _CatalogPageContent(),
    );
  }
}

class _CatalogPageContent extends StatelessWidget {
  const _CatalogPageContent();

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: BlocBuilder<CatalogCubit, CatalogState>(
            builder: (context, state) {
              final data = state.data;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CatalogHeader(
                    onSearchTap: () => context.router.push(
                      HomeSearchRoute(initialCategory: state.selectedSection),
                    ),
                  ),
                  if (data == null)
                    Expanded(
                      child: state.maybeWhen(
                        failure: (message, _, _) => _CatalogFailureView(
                          message: message,
                          onRetry: () => context.read<CatalogCubit>().loadCatalog(),
                        ),
                        orElse: () => const Center(
                          child: CircularProgressIndicator(color: AppColors.brandBrown),
                        ),
                      ),
                    )
                  else ...[
                    CatalogSectionTabs(
                      tabs: _extractMapList(data['tabs']),
                      selectedSectionId: state.selectedSection,
                      onSectionSelected: (sectionId) =>
                          context.read<CatalogCubit>().selectSection(sectionId),
                    ),
                    Expanded(
                      child: SmartRefresh(
                        onRefresh: () => context.read<CatalogCubit>().loadCatalog(),
                        child: SingleChildScrollView(
                          padding: EdgeInsets.only(
                            top: 14,
                            bottom: context.viewPadding.bottom + 116,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CatalogPromoBanner(
                                banner:
                                    data['banner'] as Map<String, dynamic>? ??
                                    const <String, dynamic>{},
                                onTap: () {
                                  final banner =
                                      data['banner'] as Map<String, dynamic>? ??
                                      const <String, dynamic>{};
                                  context.router.push(
                                    CatalogCategoryRoute(
                                      categoryId: 'new',
                                      categoryTitle: '${banner['title'] ?? ''}',
                                      section: state.selectedSection,
                                    ),
                                  );
                                },
                              ),
                              const Gap(8),
                              CatalogCategoryList(
                                categories: _extractMapList(data['categories']),
                                onCategoryTap: (category) {
                                  final id = '${category['id'] ?? ''}';
                                  if (id == 'sale') {
                                    context.router.push(const HomeSaleRoute());
                                    return;
                                  }
                                  context.router.push(
                                    CatalogCategoryRoute(
                                      categoryId: id,
                                      categoryTitle: '${category['title'] ?? ''}',
                                      section: state.selectedSection,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              );
            },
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

class _CatalogFailureView extends StatelessWidget {
  const _CatalogFailureView({required this.message, required this.onRetry});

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
