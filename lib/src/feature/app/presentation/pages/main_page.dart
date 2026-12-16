import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sartoria/src/core/presentation/widgets/layout/main_bottom_bar.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';

@RoutePage()
class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter.pageView(
      routes: const [CatalogRoute(), SelectionRoute(), HomeRoute(), FavoriteRoute(), CartRoute()],
      builder: (context, child, pageController) {
        final tabsRouter = AutoTabsRouter.of(context);
        return Scaffold(
          extendBody: true,
          body: child,
          bottomNavigationBar: MainBottomBar(tabsRouter: tabsRouter),
        );
      },
    );
  }
}
