// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AddCardPage]
class AddCardRoute extends PageRouteInfo<void> {
  const AddCardRoute({List<PageRouteInfo>? children})
    : super(AddCardRoute.name, initialChildren: children);

  static const String name = 'AddCardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddCardPage();
    },
  );
}

/// generated route for
/// [AddressDetailsPage]
class AddressDetailsRoute extends PageRouteInfo<AddressDetailsRouteArgs> {
  AddressDetailsRoute({
    String initialCity = 'Алматы',
    String initialStreet = 'пр. Достык, 97',
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         AddressDetailsRoute.name,
         args: AddressDetailsRouteArgs(
           initialCity: initialCity,
           initialStreet: initialStreet,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'AddressDetailsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddressDetailsRouteArgs>(
        orElse: () => const AddressDetailsRouteArgs(),
      );
      return AddressDetailsPage(
        initialCity: args.initialCity,
        initialStreet: args.initialStreet,
        key: args.key,
      );
    },
  );
}

class AddressDetailsRouteArgs {
  const AddressDetailsRouteArgs({
    this.initialCity = 'Алматы',
    this.initialStreet = 'пр. Достык, 97',
    this.key,
  });

  final String initialCity;

  final String initialStreet;

  final Key? key;

  @override
  String toString() {
    return 'AddressDetailsRouteArgs{initialCity: $initialCity, initialStreet: $initialStreet, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddressDetailsRouteArgs) return false;
    return initialCity == other.initialCity &&
        initialStreet == other.initialStreet &&
        key == other.key;
  }

  @override
  int get hashCode =>
      initialCity.hashCode ^ initialStreet.hashCode ^ key.hashCode;
}

/// generated route for
/// [AuthNamePage]
class AuthNameRoute extends PageRouteInfo<AuthNameRouteArgs> {
  AuthNameRoute({
    String phone = '',
    String registrationToken = '',
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         AuthNameRoute.name,
         args: AuthNameRouteArgs(
           phone: phone,
           registrationToken: registrationToken,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'AuthNameRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AuthNameRouteArgs>(
        orElse: () => const AuthNameRouteArgs(),
      );
      return AuthNamePage(
        phone: args.phone,
        registrationToken: args.registrationToken,
        key: args.key,
      );
    },
  );
}

class AuthNameRouteArgs {
  const AuthNameRouteArgs({
    this.phone = '',
    this.registrationToken = '',
    this.key,
  });

  final String phone;

  final String registrationToken;

  final Key? key;

  @override
  String toString() {
    return 'AuthNameRouteArgs{phone: $phone, registrationToken: $registrationToken, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AuthNameRouteArgs) return false;
    return phone == other.phone &&
        registrationToken == other.registrationToken &&
        key == other.key;
  }

  @override
  int get hashCode =>
      phone.hashCode ^ registrationToken.hashCode ^ key.hashCode;
}

/// generated route for
/// [AuthOtpPage]
class AuthOtpRoute extends PageRouteInfo<AuthOtpRouteArgs> {
  AuthOtpRoute({
    required String phone,
    int initialResendSeconds = 45,
    int codeLength = 4,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         AuthOtpRoute.name,
         args: AuthOtpRouteArgs(
           phone: phone,
           initialResendSeconds: initialResendSeconds,
           codeLength: codeLength,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'AuthOtpRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AuthOtpRouteArgs>();
      return AuthOtpPage(
        phone: args.phone,
        initialResendSeconds: args.initialResendSeconds,
        codeLength: args.codeLength,
        key: args.key,
      );
    },
  );
}

class AuthOtpRouteArgs {
  const AuthOtpRouteArgs({
    required this.phone,
    this.initialResendSeconds = 45,
    this.codeLength = 4,
    this.key,
  });

  final String phone;

  final int initialResendSeconds;

  final int codeLength;

  final Key? key;

  @override
  String toString() {
    return 'AuthOtpRouteArgs{phone: $phone, initialResendSeconds: $initialResendSeconds, codeLength: $codeLength, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AuthOtpRouteArgs) return false;
    return phone == other.phone &&
        initialResendSeconds == other.initialResendSeconds &&
        codeLength == other.codeLength &&
        key == other.key;
  }

  @override
  int get hashCode =>
      phone.hashCode ^
      initialResendSeconds.hashCode ^
      codeLength.hashCode ^
      key.hashCode;
}

/// generated route for
/// [CartPage]
class CartRoute extends PageRouteInfo<void> {
  const CartRoute({List<PageRouteInfo>? children})
    : super(CartRoute.name, initialChildren: children);

  static const String name = 'CartRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CartPage();
    },
  );
}

/// generated route for
/// [CatalogCategoryPage]
class CatalogCategoryRoute extends PageRouteInfo<CatalogCategoryRouteArgs> {
  CatalogCategoryRoute({
    required String categoryId,
    required String categoryTitle,
    String section = 'women',
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         CatalogCategoryRoute.name,
         args: CatalogCategoryRouteArgs(
           categoryId: categoryId,
           categoryTitle: categoryTitle,
           section: section,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'CatalogCategoryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CatalogCategoryRouteArgs>();
      return WrappedRoute(
        child: CatalogCategoryPage(
          categoryId: args.categoryId,
          categoryTitle: args.categoryTitle,
          section: args.section,
          key: args.key,
        ),
      );
    },
  );
}

class CatalogCategoryRouteArgs {
  const CatalogCategoryRouteArgs({
    required this.categoryId,
    required this.categoryTitle,
    this.section = 'women',
    this.key,
  });

  final String categoryId;

  final String categoryTitle;

  final String section;

  final Key? key;

  @override
  String toString() {
    return 'CatalogCategoryRouteArgs{categoryId: $categoryId, categoryTitle: $categoryTitle, section: $section, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CatalogCategoryRouteArgs) return false;
    return categoryId == other.categoryId &&
        categoryTitle == other.categoryTitle &&
        section == other.section &&
        key == other.key;
  }

  @override
  int get hashCode =>
      categoryId.hashCode ^
      categoryTitle.hashCode ^
      section.hashCode ^
      key.hashCode;
}

/// generated route for
/// [CatalogPage]
class CatalogRoute extends PageRouteInfo<void> {
  const CatalogRoute({List<PageRouteInfo>? children})
    : super(CatalogRoute.name, initialChildren: children);

  static const String name = 'CatalogRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CatalogPage();
    },
  );
}

/// generated route for
/// [CheckoutPage]
class CheckoutRoute extends PageRouteInfo<CheckoutRouteArgs> {
  CheckoutRoute({
    required List<Map<String, dynamic>> items,
    required num total,
    required String currency,
    String? promoCode,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         CheckoutRoute.name,
         args: CheckoutRouteArgs(
           items: items,
           total: total,
           currency: currency,
           promoCode: promoCode,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'CheckoutRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CheckoutRouteArgs>();
      return CheckoutPage(
        items: args.items,
        total: args.total,
        currency: args.currency,
        promoCode: args.promoCode,
        key: args.key,
      );
    },
  );
}

class CheckoutRouteArgs {
  const CheckoutRouteArgs({
    required this.items,
    required this.total,
    required this.currency,
    this.promoCode,
    this.key,
  });

  final List<Map<String, dynamic>> items;

  final num total;

  final String currency;

  final String? promoCode;

  final Key? key;

  @override
  String toString() {
    return 'CheckoutRouteArgs{items: $items, total: $total, currency: $currency, promoCode: $promoCode, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CheckoutRouteArgs) return false;
    return const ListEquality<Map<String, dynamic>>().equals(
          items,
          other.items,
        ) &&
        total == other.total &&
        currency == other.currency &&
        promoCode == other.promoCode &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const ListEquality<Map<String, dynamic>>().hash(items) ^
      total.hashCode ^
      currency.hashCode ^
      promoCode.hashCode ^
      key.hashCode;
}

/// generated route for
/// [ClubBonusHistoryPage]
class ClubBonusHistoryRoute extends PageRouteInfo<ClubBonusHistoryRouteArgs> {
  ClubBonusHistoryRoute({
    required Map<String, dynamic> loyalty,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         ClubBonusHistoryRoute.name,
         args: ClubBonusHistoryRouteArgs(loyalty: loyalty, key: key),
         initialChildren: children,
       );

  static const String name = 'ClubBonusHistoryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ClubBonusHistoryRouteArgs>();
      return ClubBonusHistoryPage(loyalty: args.loyalty, key: args.key);
    },
  );
}

class ClubBonusHistoryRouteArgs {
  const ClubBonusHistoryRouteArgs({required this.loyalty, this.key});

  final Map<String, dynamic> loyalty;

  final Key? key;

  @override
  String toString() {
    return 'ClubBonusHistoryRouteArgs{loyalty: $loyalty, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ClubBonusHistoryRouteArgs) return false;
    return const MapEquality<String, dynamic>().equals(
          loyalty,
          other.loyalty,
        ) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const MapEquality<String, dynamic>().hash(loyalty) ^ key.hashCode;
}

/// generated route for
/// [ClubTiersPage]
class ClubTiersRoute extends PageRouteInfo<ClubTiersRouteArgs> {
  ClubTiersRoute({
    required Map<String, dynamic> loyalty,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         ClubTiersRoute.name,
         args: ClubTiersRouteArgs(loyalty: loyalty, key: key),
         initialChildren: children,
       );

  static const String name = 'ClubTiersRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ClubTiersRouteArgs>();
      return ClubTiersPage(loyalty: args.loyalty, key: args.key);
    },
  );
}

class ClubTiersRouteArgs {
  const ClubTiersRouteArgs({required this.loyalty, this.key});

  final Map<String, dynamic> loyalty;

  final Key? key;

  @override
  String toString() {
    return 'ClubTiersRouteArgs{loyalty: $loyalty, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ClubTiersRouteArgs) return false;
    return const MapEquality<String, dynamic>().equals(
          loyalty,
          other.loyalty,
        ) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const MapEquality<String, dynamic>().hash(loyalty) ^ key.hashCode;
}

/// generated route for
/// [DeleteAccountPage]
class DeleteAccountRoute extends PageRouteInfo<DeleteAccountRouteArgs> {
  DeleteAccountRoute({
    num bonuses = 0,
    String tier = 'Gold',
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         DeleteAccountRoute.name,
         args: DeleteAccountRouteArgs(bonuses: bonuses, tier: tier, key: key),
         initialChildren: children,
       );

  static const String name = 'DeleteAccountRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DeleteAccountRouteArgs>(
        orElse: () => const DeleteAccountRouteArgs(),
      );
      return DeleteAccountPage(
        bonuses: args.bonuses,
        tier: args.tier,
        key: args.key,
      );
    },
  );
}

class DeleteAccountRouteArgs {
  const DeleteAccountRouteArgs({
    this.bonuses = 0,
    this.tier = 'Gold',
    this.key,
  });

  final num bonuses;

  final String tier;

  final Key? key;

  @override
  String toString() {
    return 'DeleteAccountRouteArgs{bonuses: $bonuses, tier: $tier, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DeleteAccountRouteArgs) return false;
    return bonuses == other.bonuses && tier == other.tier && key == other.key;
  }

  @override
  int get hashCode => bonuses.hashCode ^ tier.hashCode ^ key.hashCode;
}

/// generated route for
/// [ElementoClubPage]
class ElementoClubRoute extends PageRouteInfo<ElementoClubRouteArgs> {
  ElementoClubRoute({
    required Map<String, dynamic> loyalty,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         ElementoClubRoute.name,
         args: ElementoClubRouteArgs(loyalty: loyalty, key: key),
         initialChildren: children,
       );

  static const String name = 'ElementoClubRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ElementoClubRouteArgs>();
      return ElementoClubPage(loyalty: args.loyalty, key: args.key);
    },
  );
}

class ElementoClubRouteArgs {
  const ElementoClubRouteArgs({required this.loyalty, this.key});

  final Map<String, dynamic> loyalty;

  final Key? key;

  @override
  String toString() {
    return 'ElementoClubRouteArgs{loyalty: $loyalty, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ElementoClubRouteArgs) return false;
    return const MapEquality<String, dynamic>().equals(
          loyalty,
          other.loyalty,
        ) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const MapEquality<String, dynamic>().hash(loyalty) ^ key.hashCode;
}

/// generated route for
/// [FavoritePage]
class FavoriteRoute extends PageRouteInfo<void> {
  const FavoriteRoute({List<PageRouteInfo>? children})
    : super(FavoriteRoute.name, initialChildren: children);

  static const String name = 'FavoriteRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FavoritePage();
    },
  );
}

/// generated route for
/// [HomePage]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomePage();
    },
  );
}

/// generated route for
/// [HomeSalePage]
class HomeSaleRoute extends PageRouteInfo<void> {
  const HomeSaleRoute({List<PageRouteInfo>? children})
    : super(HomeSaleRoute.name, initialChildren: children);

  static const String name = 'HomeSaleRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return WrappedRoute(child: const HomeSalePage());
    },
  );
}

/// generated route for
/// [HomeSearchPage]
class HomeSearchRoute extends PageRouteInfo<HomeSearchRouteArgs> {
  HomeSearchRoute({
    String initialCategory = 'women',
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         HomeSearchRoute.name,
         args: HomeSearchRouteArgs(initialCategory: initialCategory, key: key),
         initialChildren: children,
       );

  static const String name = 'HomeSearchRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HomeSearchRouteArgs>(
        orElse: () => const HomeSearchRouteArgs(),
      );
      return HomeSearchPage(
        initialCategory: args.initialCategory,
        key: args.key,
      );
    },
  );
}

class HomeSearchRouteArgs {
  const HomeSearchRouteArgs({this.initialCategory = 'women', this.key});

  final String initialCategory;

  final Key? key;

  @override
  String toString() {
    return 'HomeSearchRouteArgs{initialCategory: $initialCategory, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HomeSearchRouteArgs) return false;
    return initialCategory == other.initialCategory && key == other.key;
  }

  @override
  int get hashCode => initialCategory.hashCode ^ key.hashCode;
}

/// generated route for
/// [HomeVideoPage]
class HomeVideoRoute extends PageRouteInfo<HomeVideoRouteArgs> {
  HomeVideoRoute({
    required String videoId,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         HomeVideoRoute.name,
         args: HomeVideoRouteArgs(videoId: videoId, key: key),
         initialChildren: children,
       );

  static const String name = 'HomeVideoRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HomeVideoRouteArgs>();
      return WrappedRoute(
        child: HomeVideoPage(videoId: args.videoId, key: args.key),
      );
    },
  );
}

class HomeVideoRouteArgs {
  const HomeVideoRouteArgs({required this.videoId, this.key});

  final String videoId;

  final Key? key;

  @override
  String toString() {
    return 'HomeVideoRouteArgs{videoId: $videoId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HomeVideoRouteArgs) return false;
    return videoId == other.videoId && key == other.key;
  }

  @override
  int get hashCode => videoId.hashCode ^ key.hashCode;
}

/// generated route for
/// [LauncherPage]
class LauncherRoute extends PageRouteInfo<void> {
  const LauncherRoute({List<PageRouteInfo>? children})
    : super(LauncherRoute.name, initialChildren: children);

  static const String name = 'LauncherRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LauncherPage();
    },
  );
}

/// generated route for
/// [LoginPage]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginPage();
    },
  );
}

/// generated route for
/// [LookbookPage]
class LookbookRoute extends PageRouteInfo<void> {
  const LookbookRoute({List<PageRouteInfo>? children})
    : super(LookbookRoute.name, initialChildren: children);

  static const String name = 'LookbookRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return WrappedRoute(child: const LookbookPage());
    },
  );
}

/// generated route for
/// [MainPage]
class MainRoute extends PageRouteInfo<void> {
  const MainRoute({List<PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MainPage();
    },
  );
}

/// generated route for
/// [MyAddressesPage]
class MyAddressesRoute extends PageRouteInfo<MyAddressesRouteArgs> {
  MyAddressesRoute({
    required List<Map<String, dynamic>> addresses,
    String selectedAddressId = '',
    String defaultCity = 'Алматы',
    String defaultStreet = 'пр. Достык, 97',
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         MyAddressesRoute.name,
         args: MyAddressesRouteArgs(
           addresses: addresses,
           selectedAddressId: selectedAddressId,
           defaultCity: defaultCity,
           defaultStreet: defaultStreet,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'MyAddressesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MyAddressesRouteArgs>();
      return MyAddressesPage(
        addresses: args.addresses,
        selectedAddressId: args.selectedAddressId,
        defaultCity: args.defaultCity,
        defaultStreet: args.defaultStreet,
        key: args.key,
      );
    },
  );
}

class MyAddressesRouteArgs {
  const MyAddressesRouteArgs({
    required this.addresses,
    this.selectedAddressId = '',
    this.defaultCity = 'Алматы',
    this.defaultStreet = 'пр. Достык, 97',
    this.key,
  });

  final List<Map<String, dynamic>> addresses;

  final String selectedAddressId;

  final String defaultCity;

  final String defaultStreet;

  final Key? key;

  @override
  String toString() {
    return 'MyAddressesRouteArgs{addresses: $addresses, selectedAddressId: $selectedAddressId, defaultCity: $defaultCity, defaultStreet: $defaultStreet, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MyAddressesRouteArgs) return false;
    return const ListEquality<Map<String, dynamic>>().equals(
          addresses,
          other.addresses,
        ) &&
        selectedAddressId == other.selectedAddressId &&
        defaultCity == other.defaultCity &&
        defaultStreet == other.defaultStreet &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const ListEquality<Map<String, dynamic>>().hash(addresses) ^
      selectedAddressId.hashCode ^
      defaultCity.hashCode ^
      defaultStreet.hashCode ^
      key.hashCode;
}

/// generated route for
/// [OrderDetailPage]
class OrderDetailRoute extends PageRouteInfo<OrderDetailRouteArgs> {
  OrderDetailRoute({
    required Map<String, dynamic> order,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         OrderDetailRoute.name,
         args: OrderDetailRouteArgs(order: order, key: key),
         initialChildren: children,
       );

  static const String name = 'OrderDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OrderDetailRouteArgs>();
      return OrderDetailPage(order: args.order, key: args.key);
    },
  );
}

class OrderDetailRouteArgs {
  const OrderDetailRouteArgs({required this.order, this.key});

  final Map<String, dynamic> order;

  final Key? key;

  @override
  String toString() {
    return 'OrderDetailRouteArgs{order: $order, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OrderDetailRouteArgs) return false;
    return const MapEquality<String, dynamic>().equals(order, other.order) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const MapEquality<String, dynamic>().hash(order) ^ key.hashCode;
}

/// generated route for
/// [OrderReturnItemsPage]
class OrderReturnItemsRoute extends PageRouteInfo<OrderReturnItemsRouteArgs> {
  OrderReturnItemsRoute({
    required Map<String, dynamic> order,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         OrderReturnItemsRoute.name,
         args: OrderReturnItemsRouteArgs(order: order, key: key),
         initialChildren: children,
       );

  static const String name = 'OrderReturnItemsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OrderReturnItemsRouteArgs>();
      return OrderReturnItemsPage(order: args.order, key: args.key);
    },
  );
}

class OrderReturnItemsRouteArgs {
  const OrderReturnItemsRouteArgs({required this.order, this.key});

  final Map<String, dynamic> order;

  final Key? key;

  @override
  String toString() {
    return 'OrderReturnItemsRouteArgs{order: $order, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OrderReturnItemsRouteArgs) return false;
    return const MapEquality<String, dynamic>().equals(order, other.order) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const MapEquality<String, dynamic>().hash(order) ^ key.hashCode;
}

/// generated route for
/// [OrderReturnReasonPage]
class OrderReturnReasonRoute extends PageRouteInfo<OrderReturnReasonRouteArgs> {
  OrderReturnReasonRoute({
    required Map<String, dynamic> order,
    required List<Map<String, dynamic>> selectedItems,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         OrderReturnReasonRoute.name,
         args: OrderReturnReasonRouteArgs(
           order: order,
           selectedItems: selectedItems,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'OrderReturnReasonRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OrderReturnReasonRouteArgs>();
      return OrderReturnReasonPage(
        order: args.order,
        selectedItems: args.selectedItems,
        key: args.key,
      );
    },
  );
}

class OrderReturnReasonRouteArgs {
  const OrderReturnReasonRouteArgs({
    required this.order,
    required this.selectedItems,
    this.key,
  });

  final Map<String, dynamic> order;

  final List<Map<String, dynamic>> selectedItems;

  final Key? key;

  @override
  String toString() {
    return 'OrderReturnReasonRouteArgs{order: $order, selectedItems: $selectedItems, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OrderReturnReasonRouteArgs) return false;
    return const MapEquality<String, dynamic>().equals(order, other.order) &&
        const ListEquality<Map<String, dynamic>>().equals(
          selectedItems,
          other.selectedItems,
        ) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const MapEquality<String, dynamic>().hash(order) ^
      const ListEquality<Map<String, dynamic>>().hash(selectedItems) ^
      key.hashCode;
}

/// generated route for
/// [OrderReturnSuccessPage]
class OrderReturnSuccessRoute
    extends PageRouteInfo<OrderReturnSuccessRouteArgs> {
  OrderReturnSuccessRoute({
    required num refundAmount,
    String currency = '₸',
    bool isCourierPickup = true,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         OrderReturnSuccessRoute.name,
         args: OrderReturnSuccessRouteArgs(
           refundAmount: refundAmount,
           currency: currency,
           isCourierPickup: isCourierPickup,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'OrderReturnSuccessRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OrderReturnSuccessRouteArgs>();
      return OrderReturnSuccessPage(
        refundAmount: args.refundAmount,
        currency: args.currency,
        isCourierPickup: args.isCourierPickup,
        key: args.key,
      );
    },
  );
}

class OrderReturnSuccessRouteArgs {
  const OrderReturnSuccessRouteArgs({
    required this.refundAmount,
    this.currency = '₸',
    this.isCourierPickup = true,
    this.key,
  });

  final num refundAmount;

  final String currency;

  final bool isCourierPickup;

  final Key? key;

  @override
  String toString() {
    return 'OrderReturnSuccessRouteArgs{refundAmount: $refundAmount, currency: $currency, isCourierPickup: $isCourierPickup, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OrderReturnSuccessRouteArgs) return false;
    return refundAmount == other.refundAmount &&
        currency == other.currency &&
        isCourierPickup == other.isCourierPickup &&
        key == other.key;
  }

  @override
  int get hashCode =>
      refundAmount.hashCode ^
      currency.hashCode ^
      isCourierPickup.hashCode ^
      key.hashCode;
}

/// generated route for
/// [OrderReviewPage]
class OrderReviewRoute extends PageRouteInfo<OrderReviewRouteArgs> {
  OrderReviewRoute({
    required Map<String, dynamic> order,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         OrderReviewRoute.name,
         args: OrderReviewRouteArgs(order: order, key: key),
         initialChildren: children,
       );

  static const String name = 'OrderReviewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OrderReviewRouteArgs>();
      return OrderReviewPage(order: args.order, key: args.key);
    },
  );
}

class OrderReviewRouteArgs {
  const OrderReviewRouteArgs({required this.order, this.key});

  final Map<String, dynamic> order;

  final Key? key;

  @override
  String toString() {
    return 'OrderReviewRouteArgs{order: $order, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OrderReviewRouteArgs) return false;
    return const MapEquality<String, dynamic>().equals(order, other.order) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const MapEquality<String, dynamic>().hash(order) ^ key.hashCode;
}

/// generated route for
/// [OrderReviewSuccessPage]
class OrderReviewSuccessRoute extends PageRouteInfo<void> {
  const OrderReviewSuccessRoute({List<PageRouteInfo>? children})
    : super(OrderReviewSuccessRoute.name, initialChildren: children);

  static const String name = 'OrderReviewSuccessRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OrderReviewSuccessPage();
    },
  );
}

/// generated route for
/// [OrderSuccessPage]
class OrderSuccessRoute extends PageRouteInfo<OrderSuccessRouteArgs> {
  OrderSuccessRoute({
    required Map<String, dynamic> order,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         OrderSuccessRoute.name,
         args: OrderSuccessRouteArgs(order: order, key: key),
         initialChildren: children,
       );

  static const String name = 'OrderSuccessRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OrderSuccessRouteArgs>();
      return OrderSuccessPage(order: args.order, key: args.key);
    },
  );
}

class OrderSuccessRouteArgs {
  const OrderSuccessRouteArgs({required this.order, this.key});

  final Map<String, dynamic> order;

  final Key? key;

  @override
  String toString() {
    return 'OrderSuccessRouteArgs{order: $order, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OrderSuccessRouteArgs) return false;
    return const MapEquality<String, dynamic>().equals(order, other.order) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const MapEquality<String, dynamic>().hash(order) ^ key.hashCode;
}

/// generated route for
/// [PaymentMethodsPage]
class PaymentMethodsRoute extends PageRouteInfo<PaymentMethodsRouteArgs> {
  PaymentMethodsRoute({
    required List<Map<String, dynamic>> cards,
    required List<Map<String, dynamic>> otherMethods,
    String selectedPaymentId = '',
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         PaymentMethodsRoute.name,
         args: PaymentMethodsRouteArgs(
           cards: cards,
           otherMethods: otherMethods,
           selectedPaymentId: selectedPaymentId,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'PaymentMethodsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentMethodsRouteArgs>();
      return PaymentMethodsPage(
        cards: args.cards,
        otherMethods: args.otherMethods,
        selectedPaymentId: args.selectedPaymentId,
        key: args.key,
      );
    },
  );
}

class PaymentMethodsRouteArgs {
  const PaymentMethodsRouteArgs({
    required this.cards,
    required this.otherMethods,
    this.selectedPaymentId = '',
    this.key,
  });

  final List<Map<String, dynamic>> cards;

  final List<Map<String, dynamic>> otherMethods;

  final String selectedPaymentId;

  final Key? key;

  @override
  String toString() {
    return 'PaymentMethodsRouteArgs{cards: $cards, otherMethods: $otherMethods, selectedPaymentId: $selectedPaymentId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PaymentMethodsRouteArgs) return false;
    return const ListEquality<Map<String, dynamic>>().equals(
          cards,
          other.cards,
        ) &&
        const ListEquality<Map<String, dynamic>>().equals(
          otherMethods,
          other.otherMethods,
        ) &&
        selectedPaymentId == other.selectedPaymentId &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const ListEquality<Map<String, dynamic>>().hash(cards) ^
      const ListEquality<Map<String, dynamic>>().hash(otherMethods) ^
      selectedPaymentId.hashCode ^
      key.hashCode;
}

/// generated route for
/// [PhotoshootPage]
class PhotoshootRoute extends PageRouteInfo<PhotoshootRouteArgs> {
  PhotoshootRoute({
    required String shootId,
    Map<String, dynamic>? initialShoot,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         PhotoshootRoute.name,
         args: PhotoshootRouteArgs(
           shootId: shootId,
           initialShoot: initialShoot,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'PhotoshootRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PhotoshootRouteArgs>();
      return WrappedRoute(
        child: PhotoshootPage(
          shootId: args.shootId,
          initialShoot: args.initialShoot,
          key: args.key,
        ),
      );
    },
  );
}

class PhotoshootRouteArgs {
  const PhotoshootRouteArgs({
    required this.shootId,
    this.initialShoot,
    this.key,
  });

  final String shootId;

  final Map<String, dynamic>? initialShoot;

  final Key? key;

  @override
  String toString() {
    return 'PhotoshootRouteArgs{shootId: $shootId, initialShoot: $initialShoot, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PhotoshootRouteArgs) return false;
    return shootId == other.shootId &&
        const MapEquality<String, dynamic>().equals(
          initialShoot,
          other.initialShoot,
        ) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      shootId.hashCode ^
      const MapEquality<String, dynamic>().hash(initialShoot) ^
      key.hashCode;
}

/// generated route for
/// [ProductDetailPage]
class ProductDetailRoute extends PageRouteInfo<ProductDetailRouteArgs> {
  ProductDetailRoute({
    required String productId,
    Map<String, dynamic>? initialProduct,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         ProductDetailRoute.name,
         args: ProductDetailRouteArgs(
           productId: productId,
           initialProduct: initialProduct,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'ProductDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductDetailRouteArgs>();
      return WrappedRoute(
        child: ProductDetailPage(
          productId: args.productId,
          initialProduct: args.initialProduct,
          key: args.key,
        ),
      );
    },
  );
}

class ProductDetailRouteArgs {
  const ProductDetailRouteArgs({
    required this.productId,
    this.initialProduct,
    this.key,
  });

  final String productId;

  final Map<String, dynamic>? initialProduct;

  final Key? key;

  @override
  String toString() {
    return 'ProductDetailRouteArgs{productId: $productId, initialProduct: $initialProduct, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductDetailRouteArgs) return false;
    return productId == other.productId &&
        const MapEquality<String, dynamic>().equals(
          initialProduct,
          other.initialProduct,
        ) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      productId.hashCode ^
      const MapEquality<String, dynamic>().hash(initialProduct) ^
      key.hashCode;
}

/// generated route for
/// [ProfileAddressesPage]
class ProfileAddressesRoute extends PageRouteInfo<ProfileAddressesRouteArgs> {
  ProfileAddressesRoute({
    List<Map<String, dynamic>> initialAddresses = const [],
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         ProfileAddressesRoute.name,
         args: ProfileAddressesRouteArgs(
           initialAddresses: initialAddresses,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'ProfileAddressesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProfileAddressesRouteArgs>(
        orElse: () => const ProfileAddressesRouteArgs(),
      );
      return ProfileAddressesPage(
        initialAddresses: args.initialAddresses,
        key: args.key,
      );
    },
  );
}

class ProfileAddressesRouteArgs {
  const ProfileAddressesRouteArgs({this.initialAddresses = const [], this.key});

  final List<Map<String, dynamic>> initialAddresses;

  final Key? key;

  @override
  String toString() {
    return 'ProfileAddressesRouteArgs{initialAddresses: $initialAddresses, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProfileAddressesRouteArgs) return false;
    return const ListEquality<Map<String, dynamic>>().equals(
          initialAddresses,
          other.initialAddresses,
        ) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const ListEquality<Map<String, dynamic>>().hash(initialAddresses) ^
      key.hashCode;
}

/// generated route for
/// [ProfileChangePhoneOtpPage]
class ProfileChangePhoneOtpRoute
    extends PageRouteInfo<ProfileChangePhoneOtpRouteArgs> {
  ProfileChangePhoneOtpRoute({
    required String phone,
    int initialResendSeconds = 45,
    int codeLength = 4,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         ProfileChangePhoneOtpRoute.name,
         args: ProfileChangePhoneOtpRouteArgs(
           phone: phone,
           initialResendSeconds: initialResendSeconds,
           codeLength: codeLength,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'ProfileChangePhoneOtpRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProfileChangePhoneOtpRouteArgs>();
      return ProfileChangePhoneOtpPage(
        phone: args.phone,
        initialResendSeconds: args.initialResendSeconds,
        codeLength: args.codeLength,
        key: args.key,
      );
    },
  );
}

class ProfileChangePhoneOtpRouteArgs {
  const ProfileChangePhoneOtpRouteArgs({
    required this.phone,
    this.initialResendSeconds = 45,
    this.codeLength = 4,
    this.key,
  });

  final String phone;

  final int initialResendSeconds;

  final int codeLength;

  final Key? key;

  @override
  String toString() {
    return 'ProfileChangePhoneOtpRouteArgs{phone: $phone, initialResendSeconds: $initialResendSeconds, codeLength: $codeLength, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProfileChangePhoneOtpRouteArgs) return false;
    return phone == other.phone &&
        initialResendSeconds == other.initialResendSeconds &&
        codeLength == other.codeLength &&
        key == other.key;
  }

  @override
  int get hashCode =>
      phone.hashCode ^
      initialResendSeconds.hashCode ^
      codeLength.hashCode ^
      key.hashCode;
}

/// generated route for
/// [ProfileChangePhonePage]
class ProfileChangePhoneRoute extends PageRouteInfo<void> {
  const ProfileChangePhoneRoute({List<PageRouteInfo>? children})
    : super(ProfileChangePhoneRoute.name, initialChildren: children);

  static const String name = 'ProfileChangePhoneRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileChangePhonePage();
    },
  );
}

/// generated route for
/// [ProfileEditPage]
class ProfileEditRoute extends PageRouteInfo<ProfileEditRouteArgs> {
  ProfileEditRoute({
    String initialFirstName = '',
    String initialLastName = '',
    String initialPhone = '',
    String initialEmail = '',
    String initialBirthday = '',
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         ProfileEditRoute.name,
         args: ProfileEditRouteArgs(
           initialFirstName: initialFirstName,
           initialLastName: initialLastName,
           initialPhone: initialPhone,
           initialEmail: initialEmail,
           initialBirthday: initialBirthday,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'ProfileEditRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProfileEditRouteArgs>(
        orElse: () => const ProfileEditRouteArgs(),
      );
      return ProfileEditPage(
        initialFirstName: args.initialFirstName,
        initialLastName: args.initialLastName,
        initialPhone: args.initialPhone,
        initialEmail: args.initialEmail,
        initialBirthday: args.initialBirthday,
        key: args.key,
      );
    },
  );
}

class ProfileEditRouteArgs {
  const ProfileEditRouteArgs({
    this.initialFirstName = '',
    this.initialLastName = '',
    this.initialPhone = '',
    this.initialEmail = '',
    this.initialBirthday = '',
    this.key,
  });

  final String initialFirstName;

  final String initialLastName;

  final String initialPhone;

  final String initialEmail;

  final String initialBirthday;

  final Key? key;

  @override
  String toString() {
    return 'ProfileEditRouteArgs{initialFirstName: $initialFirstName, initialLastName: $initialLastName, initialPhone: $initialPhone, initialEmail: $initialEmail, initialBirthday: $initialBirthday, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProfileEditRouteArgs) return false;
    return initialFirstName == other.initialFirstName &&
        initialLastName == other.initialLastName &&
        initialPhone == other.initialPhone &&
        initialEmail == other.initialEmail &&
        initialBirthday == other.initialBirthday &&
        key == other.key;
  }

  @override
  int get hashCode =>
      initialFirstName.hashCode ^
      initialLastName.hashCode ^
      initialPhone.hashCode ^
      initialEmail.hashCode ^
      initialBirthday.hashCode ^
      key.hashCode;
}

/// generated route for
/// [ProfileOrdersPage]
class ProfileOrdersRoute extends PageRouteInfo<ProfileOrdersRouteArgs> {
  ProfileOrdersRoute({
    List<Map<String, dynamic>>? initialOrders,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         ProfileOrdersRoute.name,
         args: ProfileOrdersRouteArgs(initialOrders: initialOrders, key: key),
         initialChildren: children,
       );

  static const String name = 'ProfileOrdersRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProfileOrdersRouteArgs>(
        orElse: () => const ProfileOrdersRouteArgs(),
      );
      return ProfileOrdersPage(
        initialOrders: args.initialOrders,
        key: args.key,
      );
    },
  );
}

class ProfileOrdersRouteArgs {
  const ProfileOrdersRouteArgs({this.initialOrders, this.key});

  final List<Map<String, dynamic>>? initialOrders;

  final Key? key;

  @override
  String toString() {
    return 'ProfileOrdersRouteArgs{initialOrders: $initialOrders, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProfileOrdersRouteArgs) return false;
    return const ListEquality<Map<String, dynamic>>().equals(
          initialOrders,
          other.initialOrders,
        ) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const ListEquality<Map<String, dynamic>>().hash(initialOrders) ^
      key.hashCode;
}

/// generated route for
/// [ProfilePage]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfilePage();
    },
  );
}

/// generated route for
/// [ProfileReturnsPage]
class ProfileReturnsRoute extends PageRouteInfo<ProfileReturnsRouteArgs> {
  ProfileReturnsRoute({
    List<Map<String, dynamic>>? initialReturns,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         ProfileReturnsRoute.name,
         args: ProfileReturnsRouteArgs(
           initialReturns: initialReturns,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'ProfileReturnsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProfileReturnsRouteArgs>(
        orElse: () => const ProfileReturnsRouteArgs(),
      );
      return ProfileReturnsPage(
        initialReturns: args.initialReturns,
        key: args.key,
      );
    },
  );
}

class ProfileReturnsRouteArgs {
  const ProfileReturnsRouteArgs({this.initialReturns, this.key});

  final List<Map<String, dynamic>>? initialReturns;

  final Key? key;

  @override
  String toString() {
    return 'ProfileReturnsRouteArgs{initialReturns: $initialReturns, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProfileReturnsRouteArgs) return false;
    return const ListEquality<Map<String, dynamic>>().equals(
          initialReturns,
          other.initialReturns,
        ) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const ListEquality<Map<String, dynamic>>().hash(initialReturns) ^
      key.hashCode;
}

/// generated route for
/// [ProfileSettingsPage]
class ProfileSettingsRoute extends PageRouteInfo<ProfileSettingsRouteArgs> {
  ProfileSettingsRoute({
    num bonuses = 0,
    String tier = 'Gold',
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         ProfileSettingsRoute.name,
         args: ProfileSettingsRouteArgs(bonuses: bonuses, tier: tier, key: key),
         initialChildren: children,
       );

  static const String name = 'ProfileSettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProfileSettingsRouteArgs>(
        orElse: () => const ProfileSettingsRouteArgs(),
      );
      return ProfileSettingsPage(
        bonuses: args.bonuses,
        tier: args.tier,
        key: args.key,
      );
    },
  );
}

class ProfileSettingsRouteArgs {
  const ProfileSettingsRouteArgs({
    this.bonuses = 0,
    this.tier = 'Gold',
    this.key,
  });

  final num bonuses;

  final String tier;

  final Key? key;

  @override
  String toString() {
    return 'ProfileSettingsRouteArgs{bonuses: $bonuses, tier: $tier, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProfileSettingsRouteArgs) return false;
    return bonuses == other.bonuses && tier == other.tier && key == other.key;
  }

  @override
  int get hashCode => bonuses.hashCode ^ tier.hashCode ^ key.hashCode;
}

/// generated route for
/// [RecipientPage]
class RecipientRoute extends PageRouteInfo<RecipientRouteArgs> {
  RecipientRoute({
    String initialFirstName = '',
    String initialLastName = '',
    String initialPhone = '',
    bool initialIsSelf = true,
    Map<String, dynamic> defaultUser = const {},
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         RecipientRoute.name,
         args: RecipientRouteArgs(
           initialFirstName: initialFirstName,
           initialLastName: initialLastName,
           initialPhone: initialPhone,
           initialIsSelf: initialIsSelf,
           defaultUser: defaultUser,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'RecipientRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<RecipientRouteArgs>(
        orElse: () => const RecipientRouteArgs(),
      );
      return RecipientPage(
        initialFirstName: args.initialFirstName,
        initialLastName: args.initialLastName,
        initialPhone: args.initialPhone,
        initialIsSelf: args.initialIsSelf,
        defaultUser: args.defaultUser,
        key: args.key,
      );
    },
  );
}

class RecipientRouteArgs {
  const RecipientRouteArgs({
    this.initialFirstName = '',
    this.initialLastName = '',
    this.initialPhone = '',
    this.initialIsSelf = true,
    this.defaultUser = const {},
    this.key,
  });

  final String initialFirstName;

  final String initialLastName;

  final String initialPhone;

  final bool initialIsSelf;

  final Map<String, dynamic> defaultUser;

  final Key? key;

  @override
  String toString() {
    return 'RecipientRouteArgs{initialFirstName: $initialFirstName, initialLastName: $initialLastName, initialPhone: $initialPhone, initialIsSelf: $initialIsSelf, defaultUser: $defaultUser, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! RecipientRouteArgs) return false;
    return initialFirstName == other.initialFirstName &&
        initialLastName == other.initialLastName &&
        initialPhone == other.initialPhone &&
        initialIsSelf == other.initialIsSelf &&
        const MapEquality<String, dynamic>().equals(
          defaultUser,
          other.defaultUser,
        ) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      initialFirstName.hashCode ^
      initialLastName.hashCode ^
      initialPhone.hashCode ^
      initialIsSelf.hashCode ^
      const MapEquality<String, dynamic>().hash(defaultUser) ^
      key.hashCode;
}

/// generated route for
/// [SelectionPage]
class SelectionRoute extends PageRouteInfo<void> {
  const SelectionRoute({List<PageRouteInfo>? children})
    : super(SelectionRoute.name, initialChildren: children);

  static const String name = 'SelectionRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SelectionPage();
    },
  );
}

/// generated route for
/// [SplashPage]
class SplashRoute extends PageRouteInfo<SplashRouteArgs> {
  SplashRoute({
    Duration duration = const Duration(milliseconds: 2200),
    VoidCallback? onCompleted,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         SplashRoute.name,
         args: SplashRouteArgs(
           duration: duration,
           onCompleted: onCompleted,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SplashRouteArgs>(
        orElse: () => const SplashRouteArgs(),
      );
      return SplashPage(
        duration: args.duration,
        onCompleted: args.onCompleted,
        key: args.key,
      );
    },
  );
}

class SplashRouteArgs {
  const SplashRouteArgs({
    this.duration = const Duration(milliseconds: 2200),
    this.onCompleted,
    this.key,
  });

  final Duration duration;

  final VoidCallback? onCompleted;

  final Key? key;

  @override
  String toString() {
    return 'SplashRouteArgs{duration: $duration, onCompleted: $onCompleted, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SplashRouteArgs) return false;
    return duration == other.duration &&
        onCompleted == other.onCompleted &&
        key == other.key;
  }

  @override
  int get hashCode => duration.hashCode ^ onCompleted.hashCode ^ key.hashCode;
}
