import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/indicators/smart_refresh.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/home/bloc/lookbook_cubit.dart';
import 'package:sartoria/src/feature/home/ui/widgets/home_failure_view.dart';
import 'package:sartoria/src/feature/home/ui/widgets/lookbook_card.dart';
import 'package:sartoria/src/feature/home/ui/widgets/lookbook_header.dart';
import 'package:sartoria/src/feature/home/ui/widgets/lookbook_tabs.dart';

@RoutePage()
class LookbookPage extends StatelessWidget implements AutoRouteWrapper {
  const LookbookPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              LookbookCubit(repository: context.repository.homeRepository)..loadLookbook(),
        ),
      ],
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return const _LookbookPageContent();
  }
}

class _LookbookPageContent extends StatelessWidget {
  const _LookbookPageContent();

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: BlocBuilder<LookbookCubit, LookbookState>(
            builder: (context, state) {
              final cubit = context.read<LookbookCubit>();
              final data = state.data;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LookbookHeader(onBackTap: () => context.router.maybePop(), onShareTap: () {}),
                  if (data == null && state.isLoading)
                    const Expanded(child: Center(child: CupertinoActivityIndicator()))
                  else if (data == null && state.failureMessage != null)
                    Expanded(
                      child: HomeFailureView(
                        message: state.failureMessage!,
                        onRetry: cubit.loadLookbook,
                      ),
                    )
                  else if (data != null) ...[
                    LookbookTabs(
                      tabs: (data['tabs'] as List<dynamic>? ?? const [])
                          .whereType<Map<String, dynamic>>()
                          .toList(),
                      selectedTabId: state.selectedTab,
                      onTabSelected: cubit.selectTab,
                    ),
                    Expanded(
                      child: SmartRefresh(
                        onRefresh: cubit.loadLookbook,
                        child: _LookbookFeedBody(data: data),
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
}

class _LookbookFeedBody extends StatelessWidget {
  const _LookbookFeedBody({required this.data});

  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    final title = '${data['title'] ?? ''}';
    final subtitle = '${data['subtitle'] ?? ''}';
    final looks = (data['looks'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 18, 16, context.viewPadding.bottom + 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.isNotEmpty)
            Text(
              title,
              style: const TextStyle(
                color: AppColors.homeTextPrimary,
                fontSize: 27,
                fontWeight: FontWeight.w300,
                height: 1.2,
              ),
            ),
          if (subtitle.isNotEmpty) ...[
            const Gap(8),
            Text(
              subtitle,
              style: const TextStyle(
                color: AppColors.homeTextSecondary,
                fontSize: 14.5,
                fontWeight: FontWeight.w400,
                height: 1.45,
              ),
            ),
          ],
          const Gap(20),
          for (var i = 0; i < looks.length; i++) ...[
            if (i > 0) const Gap(28),
            LookbookCard(
              look: looks[i],
              index: i,
              totalCount: looks.length,
              onBuyLookTap: () {
                final look = looks[i];
                final productId = look['product_id'] as String?;
                if (productId != null && productId.isNotEmpty) {
                  context.router.push(
                    ProductDetailRoute(productId: productId, initialProduct: look),
                  );
                  return;
                }
                final slug = '${look['slug'] ?? look['id'] ?? ''}';
                if (slug.isNotEmpty) {
                  context.router.push(PhotoshootRoute(shootId: slug, initialShoot: look));
                }
              },
              onTryAiTap: () => context.router.popUntilRoot(),
            ),
          ],
        ],
      ),
    );
  }
}
