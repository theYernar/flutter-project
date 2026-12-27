import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/feature/cart/data/cart_mock_data.dart';
import 'package:sartoria/src/feature/cart/model/cart_dto.dart';
import 'package:sartoria/src/feature/cart/model/order_dto.dart';

abstract interface class ICartRemoteDS {
  Future<CartResponseDTO> getAccountCart();

  Future<CartResponseDTO> addCartItem({required int variantId, int quantity = 1});

  Future<CartResponseDTO> updateCartItem({required int variantId, required int quantity});

  Future<CartResponseDTO> removeCartItem({required int variantId});

  Future<Map<String, dynamic>> getCheckoutConfig();

  Future<OrderResponseDTO> createOrder(CreateOrderRequestDTO request);

  Future<OrderResponseDTO> createAccountOrder(CreateOrderRequestDTO request);
}

final class CartRemoteDSImpl implements ICartRemoteDS {
  const CartRemoteDSImpl({required this._restClient});

  final IRestClient _restClient;

  @override
  Future<CartResponseDTO> getAccountCart() async {
    final response = await _restClient.get('/api/v1/account/cart');
    return CartResponseDTO.fromJson(response);
  }

  @override
  Future<CartResponseDTO> addCartItem({required int variantId, int quantity = 1}) async {
    final response = await _restClient.post(
      '/api/v1/account/cart',
      body: {'variant_id': variantId, 'quantity': quantity},
    );
    return CartResponseDTO.fromJson(response);
  }

  @override
  Future<CartResponseDTO> updateCartItem({required int variantId, required int quantity}) async {
    final response = await _restClient.put(
      '/api/v1/account/cart/$variantId',
      body: {'quantity': quantity},
    );
    return CartResponseDTO.fromJson(response);
  }

  @override
  Future<CartResponseDTO> removeCartItem({required int variantId}) async {
    final response = await _restClient.delete('/api/v1/account/cart/$variantId');
    return CartResponseDTO.fromJson(response);
  }

  @override
  Future<Map<String, dynamic>> getCheckoutConfig() async {
    return checkoutMockConfig;
  }

  @override
  Future<OrderResponseDTO> createOrder(CreateOrderRequestDTO request) async {
    final response = await _restClient.post('/api/v1/orders', body: request.toJson());
    return OrderResponseDTO.fromJson(response);
  }

  @override
  Future<OrderResponseDTO> createAccountOrder(CreateOrderRequestDTO request) async {
    final response = await _restClient.post('/api/v1/account/orders', body: request.toJson());
    return OrderResponseDTO.fromJson(response);
  }
}
