import 'package:sartoria/src/feature/cart/data/cart_remote_ds.dart';

abstract interface class ICartRepository {
  Future<Map<String, dynamic>> getCart();

  Future<Map<String, dynamic>> getCheckoutConfig();

  Future<Map<String, dynamic>> submitOrder(Map<String, dynamic> payload);
}

final class CartRepositoryImpl implements ICartRepository {
  const CartRepositoryImpl({required this._remoteDS});

  final ICartRemoteDS _remoteDS;

  @override
  Future<Map<String, dynamic>> getCart() {
    return _remoteDS.getCart();
  }

  @override
  Future<Map<String, dynamic>> getCheckoutConfig() {
    return _remoteDS.getCheckoutConfig();
  }

  @override
  Future<Map<String, dynamic>> submitOrder(Map<String, dynamic> payload) {
    return _remoteDS.submitOrder(payload);
  }
}
