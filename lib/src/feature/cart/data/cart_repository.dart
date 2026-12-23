import 'dart:math';

import 'package:sartoria/src/feature/cart/data/cart_remote_ds.dart';
import 'package:sartoria/src/feature/cart/model/order_dto.dart';
import 'package:sartoria/src/feature/product/data/product_dto_mapper.dart';

abstract interface class ICartRepository {
  Future<Map<String, dynamic>> getCart();

  Future<Map<String, dynamic>> getCheckoutConfig();

  Future<OrderResponseDTO> createOrder(CreateOrderRequestDTO request);

  Future<Map<String, dynamic>> submitOrder(Map<String, dynamic> payload);
}

final class CartRepositoryImpl implements ICartRepository {
  const CartRepositoryImpl({required this._remoteDS});

  final ICartRemoteDS _remoteDS;

  @override
  Future<Map<String, dynamic>> getCart() => _remoteDS.getCart();

  @override
  Future<Map<String, dynamic>> getCheckoutConfig() => _remoteDS.getCheckoutConfig();

  @override
  Future<OrderResponseDTO> createOrder(CreateOrderRequestDTO request) =>
      _remoteDS.createOrder(request);

  @override
  Future<Map<String, dynamic>> submitOrder(Map<String, dynamic> payload) async {
    final rawItems = (payload['items'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();

    final orderItems = rawItems
        .map(
          (item) => CreateOrderItemDTO(
            variantId: (item['variant_id'] as int?) ?? 13,
            quantity: (item['quantity'] as int?) ?? 1,
          ),
        )
        .toList();

    final request = CreateOrderRequestDTO(
      idempotencyKey: '${payload['idempotency_key'] ?? _generateUuidV4()}',
      name: '${payload['recipient_name'] ?? ''}',
      phone: '${payload['recipient_phone'] ?? ''}',
      email: payload['recipient_email'] as String?,
      address: '${payload['address'] ?? ''}',
      comment: payload['comment'] as String?,
      items: orderItems,
    );

    final response = await _remoteDS.createOrder(request);
    final orderNumber = response.orderNumber ?? response.number ?? '${response.id ?? ''}';

    return {
      'order_number': orderNumber.isNotEmpty ? orderNumber : '—',
      'delivery_method': payload['delivery_method'] ?? 'courier',
      'delivery_slot_label': payload['delivery_slot_label'] ?? '',
      'address': response.address ?? payload['address'] ?? '',
      'total_quantity': payload['total_quantity'] ?? 0,
      'total': response.total ?? payload['total'] ?? 0,
      'currency': formatCurrencySymbol(response.currency ?? payload['currency'] as String?),
      'items': rawItems,
    };
  }

  String _generateUuidV4() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;

    String hex(int start, int end) =>
        bytes.sublist(start, end).map((b) => b.toRadixString(16).padLeft(2, '0')).join();

    return '${hex(0, 4)}-${hex(4, 6)}-${hex(6, 8)}-${hex(8, 10)}-${hex(10, 16)}';
  }
}
