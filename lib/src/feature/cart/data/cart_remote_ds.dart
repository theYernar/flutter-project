import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/feature/cart/data/cart_mock_data.dart';

abstract interface class ICartRemoteDS {
  Future<Map<String, dynamic>> getCart();

  Future<Map<String, dynamic>> getCheckoutConfig();

  Future<Map<String, dynamic>> submitOrder(Map<String, dynamic> payload);
}

final class CartRemoteDSImpl implements ICartRemoteDS {
  CartRemoteDSImpl({required this._restClient});

  // ignore: unused_field
  final IRestClient _restClient;
  bool _hasSimulatedPaymentDecline = false;

  @override
  Future<Map<String, dynamic>> getCart() async {
    // TODO: Replace mock response with `_restClient.get('/api/cart')`.
    return cartMockData;
  }

  @override
  Future<Map<String, dynamic>> getCheckoutConfig() async {
    // TODO: Replace mock response with `_restClient.get('/api/checkout/config')`.
    return checkoutMockConfig;
  }

  @override
  Future<Map<String, dynamic>> submitOrder(Map<String, dynamic> payload) async {
    // TODO: Replace mock response with `_restClient.post('/api/orders', body: payload)`.
    final isCardPayment = (payload['payment_brand'] as String?)?.isNotEmpty == true;
    if (isCardPayment && !_hasSimulatedPaymentDecline) {
      _hasSimulatedPaymentDecline = true;
      throw const CustomBackendException(
        message: 'Bank declined the payment',
        cause: {'code': 'payment_declined'},
        statusCode: 402,
      );
    }

    return {
      'order_number': '78412',
      'delivery_method': payload['delivery_method'] ?? 'courier',
      'delivery_slot_label': payload['delivery_slot_label'] ?? 'Завтра, 10–14',
      'address': payload['address'] ?? checkoutMockConfig['pickup_address'],
      'total_quantity': payload['total_quantity'] ?? 0,
      'total': payload['total'] ?? 0,
      'currency': payload['currency'] ?? '₸',
      'items': payload['items'] ?? const <Map<String, dynamic>>[],
    };
  }
}
