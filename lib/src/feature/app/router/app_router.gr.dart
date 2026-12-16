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
      return CatalogCategoryPage(
        categoryId: args.categoryId,
        categoryTitle: args.categoryTitle,
        section: args.section,
        key: args.key,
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
      return const HomeSalePage();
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
      return HomeVideoPage(videoId: args.videoId, key: args.key);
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
      return const LookbookPage();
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
      return PhotoshootPage(
        shootId: args.shootId,
        initialShoot: args.initialShoot,
        key: args.key,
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
      return ProductDetailPage(
        productId: args.productId,
        initialProduct: args.initialProduct,
        key: args.key,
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
