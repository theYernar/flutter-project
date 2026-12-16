import 'package:auto_route/auto_route.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:sartoria/src/feature/app/presentation/pages/launcher_page.dart';
import 'package:sartoria/src/feature/app/presentation/pages/main_page.dart';
import 'package:sartoria/src/feature/auth/ui/pages/login_page.dart';
import 'package:sartoria/src/feature/cart/ui/pages/add_card_page.dart';
import 'package:sartoria/src/feature/cart/ui/pages/address_details_page.dart';
import 'package:sartoria/src/feature/cart/ui/pages/cart_page.dart';
import 'package:sartoria/src/feature/cart/ui/pages/checkout_page.dart';
import 'package:sartoria/src/feature/cart/ui/pages/my_addresses_page.dart';
import 'package:sartoria/src/feature/cart/ui/pages/order_success_page.dart';
import 'package:sartoria/src/feature/cart/ui/pages/payment_methods_page.dart';
import 'package:sartoria/src/feature/cart/ui/pages/recipient_page.dart';
import 'package:sartoria/src/feature/catalog/ui/pages/catalog_category_page.dart';
import 'package:sartoria/src/feature/catalog/ui/pages/catalog_page.dart';
import 'package:sartoria/src/feature/favorite/ui/pages/favorite_page.dart';
import 'package:sartoria/src/feature/home/ui/pages/home_page.dart';
import 'package:sartoria/src/feature/home/ui/pages/home_sale_page.dart';
import 'package:sartoria/src/feature/home/ui/pages/home_search_page.dart';
import 'package:sartoria/src/feature/home/ui/pages/home_video_page.dart';
import 'package:sartoria/src/feature/home/ui/pages/lookbook_page.dart';
import 'package:sartoria/src/feature/home/ui/pages/photoshoot_page.dart';
import 'package:sartoria/src/feature/product/ui/pages/product_detail_page.dart';
import 'package:sartoria/src/feature/profile/ui/pages/profile_page.dart';
import 'package:sartoria/src/feature/selection/ui/pages/selection_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes {
    return [
      ///
      /// Launcher
      ///
      AutoRoute(
        page: LauncherRoute.page,
        initial: true,
        children: [
          AutoRoute(page: CatalogRoute.page),
          AutoRoute(page: SelectionRoute.page),
          AutoRoute(page: HomeRoute.page, initial: true),
          AutoRoute(page: FavoriteRoute.page),
          AutoRoute(page: CartRoute.page),
        ],
      ),

      ///
      /// Auth
      ///
      AutoRoute(page: LoginRoute.page),

      ///
      /// Home
      ///
      AutoRoute(page: HomeSearchRoute.page),
      AutoRoute(page: HomeSaleRoute.page),
      AutoRoute(page: PhotoshootRoute.page),
      AutoRoute(page: HomeVideoRoute.page),
      AutoRoute(page: LookbookRoute.page),

      ///
      /// Catalog
      ///
      AutoRoute(page: CatalogCategoryRoute.page),

      ///
      /// Product
      ///
      AutoRoute(page: ProductDetailRoute.page),

      ///
      /// Profile
      ///
      AutoRoute(page: ProfileRoute.page),

      ///
      /// Checkout
      ///
      AutoRoute(page: CheckoutRoute.page),
      AutoRoute(page: AddressDetailsRoute.page),
      AutoRoute(page: MyAddressesRoute.page),
      AutoRoute(page: RecipientRoute.page),
      AutoRoute(page: PaymentMethodsRoute.page),
      AutoRoute(page: AddCardRoute.page),
      AutoRoute(page: OrderSuccessRoute.page),
    ];
  }
}
