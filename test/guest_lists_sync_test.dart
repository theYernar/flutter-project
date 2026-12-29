import 'package:flutter_test/flutter_test.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/cart/bloc/cart_cubit.dart';
import 'package:sartoria/src/feature/cart/data/cart_remote_ds.dart';
import 'package:sartoria/src/feature/cart/data/cart_repository.dart';
import 'package:sartoria/src/feature/cart/model/cart_dto.dart';
import 'package:sartoria/src/feature/cart/model/order_dto.dart';
import 'package:sartoria/src/feature/favorite/bloc/favorite_cubit.dart';
import 'package:sartoria/src/feature/favorite/data/favorite_remote_ds.dart';
import 'package:sartoria/src/feature/favorite/data/favorite_repository.dart';
import 'package:sartoria/src/feature/home/model/editorial_dto.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';

import 'helpers/fake_repositories.dart';

final class _StubCartRemoteDS implements ICartRemoteDS {
  @override
  Future<CartResponseDTO> getAccountCart() async => const CartResponseDTO(items: [], count: 0);

  @override
  Future<CartResponseDTO> addCartItem({required int variantId, int quantity = 1}) async =>
      const CartResponseDTO(items: [], count: 0);

  @override
  Future<CartResponseDTO> updateCartItem({required int variantId, required int quantity}) async =>
      const CartResponseDTO(items: [], count: 0);

  @override
  Future<CartResponseDTO> removeCartItem({required int variantId}) async =>
      const CartResponseDTO(items: [], count: 0);

  @override
  Future<Map<String, dynamic>> getCheckoutConfig() async => const {};

  @override
  Future<OrderResponseDTO> createOrder(CreateOrderRequestDTO request) async =>
      const OrderResponseDTO(reference: 'GUEST-1');

  @override
  Future<OrderResponseDTO> createAccountOrder(CreateOrderRequestDTO request) async =>
      const OrderResponseDTO(reference: 'ACC-1');
}

final class _StubFavoriteRemoteDS implements IFavoriteRemoteDS {
  @override
  Future<List<ProductDTO>> getAccountFavorites() async => const [];

  @override
  Future<void> addFavorite(String slug) async {}

  @override
  Future<void> removeFavorite(String slug) async {}

  @override
  Future<List<EditorialDTO>> getAccountLooks() async => const [];

  @override
  Future<void> addLook(String slug) async {}

  @override
  Future<void> removeLook(String slug) async {}
}

void main() {
  test('syncs guest cart, favorites, and looks once on sign-in and clears local cache', () async {
    final authRepo = FakeAuthRepository(authenticated: false);
    final cartRepo = CartRepositoryImpl(remoteDS: _StubCartRemoteDS(), authRepository: authRepo);
    final favoriteRepo = FavoriteRepositoryImpl(
      remoteDS: _StubFavoriteRemoteDS(),
      authRepository: authRepo,
    );
    final appBloc = AppBloc(
      authRepository: authRepo,
      cartRepository: cartRepo,
      favoriteRepository: favoriteRepo,
    );
    addTearDown(() async {
      await appBloc.close();
      await authRepo.dispose();
    });

    await cartRepo.addItem(
      variantId: 3,
      quantity: 2,
      itemPreview: {'slug': 'demo-dress-midi', 'title': 'Платье миди', 'price': 54900},
    );
    await favoriteRepo.addFavorite('demo-dress-midi', itemPreview: {'title': 'Платье миди'});
    await favoriteRepo.addLook('demo-collection', lookPreview: {'title': 'Коллекция'});

    expect(cartRepo.guestCartPayload, [
      {'variant_id': 3, 'quantity': 2},
    ]);
    expect(favoriteRepo.guestFavoriteSlugs, ['demo-dress-midi']);
    expect(favoriteRepo.guestLookSlugs, ['demo-collection']);

    authRepo.authenticated = true;
    appBloc.add(const AppEvent.signedIn());
    await expectLater(appBloc.stream, emits(const AppState.authenticated()));

    expect(authRepo.syncGuestListsCalls, 1);
    expect(authRepo.syncPushTokenCalls, 1);
    expect(authRepo.lastSyncedCart, [
      {'variant_id': 3, 'quantity': 2},
    ]);
    expect(authRepo.lastSyncedFavorites, ['demo-dress-midi']);
    expect(authRepo.lastSyncedLooks, ['demo-collection']);
    expect(cartRepo.guestCartPayload, isEmpty);
    expect(favoriteRepo.guestFavoriteSlugs, isEmpty);
    expect(favoriteRepo.guestLookSlugs, isEmpty);
  });

  test('CartCubit updates automatically when item is added via CartRepository', () async {
    final authRepo = FakeAuthRepository(authenticated: false);
    final cartRepo = CartRepositoryImpl(remoteDS: _StubCartRemoteDS(), authRepository: authRepo);
    final cartCubit = CartCubit(repository: cartRepo);
    addTearDown(() async {
      await cartCubit.close();
      await cartRepo.dispose();
      await authRepo.dispose();
    });

    await cartCubit.loadCart();
    expect(cartCubit.state.items, isEmpty);

    await cartRepo.addItem(
      variantId: 7,
      itemPreview: {'slug': 'demo-dress-midi', 'title': 'Платье миди', 'price': 54900},
    );
    await Future<void>.delayed(Duration.zero);

    expect(cartCubit.state.items, hasLength(1));
    expect(cartCubit.state.totalQuantity, 1);
    expect(cartCubit.state.items.first['variant_id'], 7);
  });

  test('FavoriteCubit keeps item visible on heart tap and allows undo re-favorite', () async {
    final authRepo = FakeAuthRepository(authenticated: false);
    final favoriteRepo = FavoriteRepositoryImpl(
      remoteDS: _StubFavoriteRemoteDS(),
      authRepository: authRepo,
    );
    await favoriteRepo.addFavorite('demo-dress-midi', itemPreview: {'title': 'Платье миди'});

    final cubit = FavoriteCubit(repository: favoriteRepo);
    addTearDown(() async {
      await cubit.close();
      await favoriteRepo.dispose();
      await authRepo.dispose();
    });

    await cubit.loadFavorites();
    expect(cubit.state.items, hasLength(1));
    expect(cubit.state.unfavoritedItemIds, isEmpty);

    await cubit.toggleItemFavorite('demo-dress-midi');
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state.items, hasLength(1));
    expect(cubit.state.unfavoritedItemIds, contains('demo-dress-midi'));
    expect(favoriteRepo.isFavorite('demo-dress-midi'), isFalse);

    await cubit.toggleItemFavorite('demo-dress-midi');
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state.items, hasLength(1));
    expect(cubit.state.unfavoritedItemIds, isEmpty);
    expect(favoriteRepo.isFavorite('demo-dress-midi'), isTrue);

    // Removing externally (e.g. from ProductDetailPage) keeps item in list with unmarked heart
    await favoriteRepo.removeFavorite('demo-dress-midi');
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state.items, hasLength(1));
    expect(cubit.state.unfavoritedItemIds, contains('demo-dress-midi'));

    // Adding a brand new item externally immediately shows it in FavoriteCubit
    await favoriteRepo.addFavorite('demo-jacket-classic', itemPreview: {'title': 'Жакет'});
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state.items.map((e) => e['slug']), contains('demo-jacket-classic'));
  });
}
