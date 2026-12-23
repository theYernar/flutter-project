import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/feature/cart/data/cart_mock_data.dart';
import 'package:sartoria/src/feature/cart/model/order_dto.dart';

abstract interface class ICartRemoteDS {
  Future<Map<String, dynamic>> getCart();

  Future<Map<String, dynamic>> getCheckoutConfig();

  Future<OrderResponseDTO> createOrder(CreateOrderRequestDTO request);
}

final class CartRemoteDSImpl implements ICartRemoteDS {
  const CartRemoteDSImpl({required this._restClient});

  final IRestClient _restClient;

  @override
  Future<Map<String, dynamic>> getCart() async {
    // Cart sync is not yet implemented on backend (per API v1 docs).
    return cartMockData;
  }

  @override
  Future<Map<String, dynamic>> getCheckoutConfig() async {
    // Delivery/payment endpoints are not yet implemented on backend (per API v1 docs).
    return checkoutMockConfig;
  }

  @override
  Future<OrderResponseDTO> createOrder(CreateOrderRequestDTO request) async {
    final response = await _restClient.post('/api/v1/orders', body: request.toJson());
    return OrderResponseDTO.fromJson(response);
  }
}
