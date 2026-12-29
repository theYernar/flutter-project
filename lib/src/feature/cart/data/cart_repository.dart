import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:sartoria/src/core/utils/extensions/string_extension.dart';
import 'package:sartoria/src/feature/auth/data/auth_repository.dart';
import 'package:sartoria/src/feature/cart/data/cart_remote_ds.dart';
import 'package:sartoria/src/feature/cart/model/cart_dto.dart';
import 'package:sartoria/src/feature/cart/model/order_dto.dart';
import 'package:sartoria/src/feature/product/data/product_dto_mapper.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class ICartRepository {
  Stream<Map<String, dynamic>?> get cartChanges;

  Future<Map<String, dynamic>> getCart();

  Future<Map<String, dynamic>> addItem({
    required int variantId,
    int quantity = 1,
    Map<String, dynamic>? itemPreview,
  });

  Future<Map<String, dynamic>> updateItemQuantity({required int variantId, required int quantity});

  Future<Map<String, dynamic>> removeItem({required int variantId});

  List<Map<String, dynamic>> get guestCartPayload;

  Future<void> clearGuestCart();

  Future<Map<String, dynamic>> getCheckoutConfig();

  Future<OrderResponseDTO> createOrder(CreateOrderRequestDTO request);

  Future<Map<String, dynamic>> submitOrder(Map<String, dynamic> payload);

  Future<void> dispose();
}

final class CartRepositoryImpl implements ICartRepository {
  CartRepositoryImpl({
    required this._remoteDS,
    required this._authRepository,
    this._profileRepository,
    this._sharedPreferences,
  });

  static const String _guestCartPrefsKey = 'guest_cart_items_v1';
  static const int _maxItemQuantity = 20;

  final ICartRemoteDS _remoteDS;
  final IAuthRepository _authRepository;
  final IProfileRepository? _profileRepository;
  final SharedPreferencesWithCache? _sharedPreferences;
  final StreamController<Map<String, dynamic>?> _cartChangesController =
      StreamController<Map<String, dynamic>?>.broadcast();

  List<Map<String, dynamic>>? _guestItems;

  @override
  Stream<Map<String, dynamic>?> get cartChanges => _cartChangesController.stream;

  void _notifyCartChanged([Map<String, dynamic>? payload]) {
    if (!_cartChangesController.isClosed) {
      _cartChangesController.add(payload);
    }
  }

  List<Map<String, dynamic>> _ensureGuestItems() {
    final existing = _guestItems;
    if (existing != null) return existing;

    final raw = _sharedPreferences?.getString(_guestCartPrefsKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          _guestItems = decoded
              .whereType<Map<String, dynamic>>()
              .map((item) => Map<String, dynamic>.from(item))
              .toList();
          return _guestItems!;
        }
      } on Object {
        // Ignore corrupted guest cart cache and start clean.
      }
    }

    _guestItems = <Map<String, dynamic>>[];
    return _guestItems!;
  }

  Future<void> _persistGuestItems() async {
    final prefs = _sharedPreferences;
    if (prefs == null) return;
    final items = _ensureGuestItems();
    if (items.isEmpty) {
      await prefs.remove(_guestCartPrefsKey);
      return;
    }
    await prefs.setString(_guestCartPrefsKey, jsonEncode(items));
  }

  @override
  Future<Map<String, dynamic>> getCart() async {
    if (_authRepository.isAuthenticated) {
      final dto = await _remoteDS.getAccountCart();
      return _mapCartResponse(dto);
    }
    return _buildGuestCartResponse();
  }

  @override
  Future<Map<String, dynamic>> addItem({
    required int variantId,
    int quantity = 1,
    Map<String, dynamic>? itemPreview,
  }) async {
    final safeQty = quantity.clamp(1, _maxItemQuantity);
    if (_authRepository.isAuthenticated) {
      final dto = await _remoteDS.addCartItem(variantId: variantId, quantity: safeQty);
      final mapped = _mapCartResponse(dto);
      _notifyCartChanged(mapped);
      return mapped;
    }

    final items = _ensureGuestItems();
    final existingIndex = items.indexWhere((item) => (item['variant_id'] as int?) == variantId);
    if (existingIndex != -1) {
      final currentQty = (items[existingIndex]['quantity'] as int?) ?? 1;
      items[existingIndex] = {
        ...items[existingIndex],
        'quantity': (currentQty + safeQty).clamp(1, _maxItemQuantity),
      };
    } else {
      final preview = itemPreview ?? const <String, dynamic>{};
      items.add({
        'id': '$variantId',
        'variant_id': variantId,
        'product_id': '${preview['slug'] ?? preview['product_id'] ?? preview['id'] ?? ''}',
        'slug': '${preview['slug'] ?? ''}',
        'title': '${preview['title'] ?? preview['name'] ?? ''}',
        'color_name': '${preview['color_name'] ?? preview['color'] ?? ''}',
        'size': '${preview['size'] ?? ''}',
        'price': preview['price'] as num? ?? 0,
        'original_price': preview['original_price'],
        'sale_price': preview['sale_price'],
        'quantity': safeQty,
        'max_quantity': _maxItemQuantity,
        'available': true,
        'currency': '${preview['currency'] ?? '₸'}',
        'image_url': '${preview['image_url'] ?? ''}',
        if (preview['sizes'] is List) 'sizes': preview['sizes'],
      });
    }

    await _persistGuestItems();
    final guestCart = _buildGuestCartResponse();
    _notifyCartChanged(guestCart);
    return guestCart;
  }

  @override
  Future<Map<String, dynamic>> updateItemQuantity({
    required int variantId,
    required int quantity,
  }) async {
    if (quantity <= 0) {
      return removeItem(variantId: variantId);
    }

    final clamped = quantity.clamp(1, _maxItemQuantity);
    if (_authRepository.isAuthenticated) {
      final dto = await _remoteDS.updateCartItem(variantId: variantId, quantity: clamped);
      final mapped = _mapCartResponse(dto);
      _notifyCartChanged(mapped);
      return mapped;
    }

    final items = _ensureGuestItems();
    for (var i = 0; i < items.length; i++) {
      if ((items[i]['variant_id'] as int?) == variantId) {
        items[i] = {...items[i], 'quantity': clamped};
        break;
      }
    }
    await _persistGuestItems();
    final guestCart = _buildGuestCartResponse();
    _notifyCartChanged(guestCart);
    return guestCart;
  }

  @override
  Future<Map<String, dynamic>> removeItem({required int variantId}) async {
    if (_authRepository.isAuthenticated) {
      final dto = await _remoteDS.removeCartItem(variantId: variantId);
      final mapped = _mapCartResponse(dto);
      _notifyCartChanged(mapped);
      return mapped;
    }

    _ensureGuestItems().removeWhere((item) => (item['variant_id'] as int?) == variantId);
    await _persistGuestItems();
    final guestCart = _buildGuestCartResponse();
    _notifyCartChanged(guestCart);
    return guestCart;
  }

  @override
  List<Map<String, dynamic>> get guestCartPayload {
    return _ensureGuestItems()
        .where((item) {
          final variantId = item['variant_id'] as int?;
          final quantity = (item['quantity'] as int?) ?? 1;
          return variantId != null && variantId > 0 && quantity > 0;
        })
        .map(
          (item) => {
            'variant_id': item['variant_id'] as int,
            'quantity': ((item['quantity'] as int?) ?? 1).clamp(1, _maxItemQuantity),
          },
        )
        .toList();
  }

  @override
  Future<void> clearGuestCart() async {
    _guestItems = <Map<String, dynamic>>[];
    await _sharedPreferences?.remove(_guestCartPrefsKey);
    _notifyCartChanged();
  }

  @override
  Future<Map<String, dynamic>> getCheckoutConfig() async {
    final baseConfig = Map<String, dynamic>.from(await _remoteDS.getCheckoutConfig());
    final boutiqueAddress = _authRepository.cachedSettings?.boutiqueAddress?.trim();
    if (boutiqueAddress != null && boutiqueAddress.isNotEmpty) {
      baseConfig['pickup_address'] = boutiqueAddress;
    }
    if (!_authRepository.isAuthenticated) return baseConfig;

    final customer = _authRepository.currentCustomer;
    if (customer != null) {
      baseConfig['default_user'] = {
        'first_name': customer.name ?? '',
        'last_name': customer.lastName ?? '',
        'phone': (customer.phone ?? '').formatAsPhone(),
      };
    }

    final profileRepo = _profileRepository;
    if (profileRepo != null) {
      try {
        final addresses = await profileRepo.getAddresses();
        baseConfig['saved_addresses'] = addresses;
      } on Object {
        // Keep base checkout config if account addresses fail to load.
      }
    }

    return baseConfig;
  }

  @override
  Future<OrderResponseDTO> createOrder(CreateOrderRequestDTO request) {
    return _authRepository.isAuthenticated
        ? _remoteDS.createAccountOrder(request)
        : _remoteDS.createOrder(request);
  }

  @override
  Future<Map<String, dynamic>> submitOrder(Map<String, dynamic> payload) async {
    final rawItems = (payload['items'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();

    final orderItems = rawItems
        .map(
          (item) => CreateOrderItemDTO(
            variantId: (item['variant_id'] as int?) ?? int.tryParse('${item['id'] ?? ''}') ?? 0,
            quantity: (item['quantity'] as int?) ?? 1,
          ),
        )
        .where((item) => item.variantId > 0)
        .toList();

    final rawPhone = '${payload['recipient_phone'] ?? ''}';
    final normalizedPhone = rawPhone.toApiPhone();

    final request = CreateOrderRequestDTO(
      idempotencyKey: '${payload['idempotency_key'] ?? _generateUuidV4()}',
      name: '${payload['recipient_name'] ?? ''}'.trim(),
      phone: normalizedPhone.isNotEmpty ? normalizedPhone : rawPhone.trim(),
      email: payload['recipient_email'] as String?,
      address: '${payload['address'] ?? ''}'.trim(),
      comment: payload['comment'] as String?,
      items: orderItems,
    );

    final response = await createOrder(request);

    if (!_authRepository.isAuthenticated) {
      final submittedVariantIds = orderItems.map((e) => e.variantId).toSet();
      _ensureGuestItems().removeWhere(
        (item) => submittedVariantIds.contains(item['variant_id'] as int?),
      );
      await _persistGuestItems();
      _notifyCartChanged(_buildGuestCartResponse());
    } else {
      _notifyCartChanged();
    }

    final orderNumber =
        response.number ?? response.orderNumber ?? response.reference ?? '${response.id ?? ''}';
    final resolvedAddress =
        response.recipient?.address ?? response.address ?? '${payload['address'] ?? ''}';

    return {
      'reference': response.reference ?? orderNumber,
      'order_number': orderNumber.isNotEmpty ? orderNumber : '—',
      'delivery_method': payload['delivery_method'] ?? 'courier',
      'delivery_slot_label': payload['delivery_slot_label'] ?? '',
      'address': resolvedAddress,
      'total_quantity': payload['total_quantity'] ?? 0,
      'total': response.total ?? payload['total'] ?? 0,
      'currency': formatCurrencySymbol(response.currency ?? payload['currency'] as String?),
      'items': rawItems,
    };
  }

  Map<String, dynamic> _mapCartResponse(CartResponseDTO dto) {
    final currency = formatCurrencySymbol(dto.currency);
    final items = (dto.items ?? const <CartItemDTO>[]).map((item) {
      final basePrice = item.price ?? 0;
      final salePrice = item.salePrice;
      final hasSale = salePrice != null && salePrice > 0 && basePrice > salePrice;
      final effectivePrice = hasSale ? salePrice : basePrice;

      return <String, dynamic>{
        'id': '${item.variantId ?? item.productSlug ?? ''}',
        'variant_id': item.variantId,
        'product_id': item.productSlug ?? '',
        'slug': item.productSlug ?? '',
        'sku': item.sku ?? '',
        'title': item.name ?? '',
        'color_name': item.color ?? '',
        'size': item.size ?? '',
        'price': effectivePrice,
        'original_price': hasSale ? basePrice : null,
        'sale_price': hasSale ? salePrice : null,
        'quantity': item.quantity ?? 1,
        'max_quantity': item.maxQuantity,
        'available': item.available ?? true,
        'currency': currency,
        'image_url': item.imageUrl ?? '',
      };
    }).toList();

    return {
      'currency': currency,
      'count': dto.count ?? items.fold<int>(0, (sum, i) => sum + ((i['quantity'] as int?) ?? 1)),
      'total': dto.total,
      'items': items,
      'from_favorites': const <Map<String, dynamic>>[],
    };
  }

  Map<String, dynamic> _buildGuestCartResponse() {
    final items = _ensureGuestItems().map((item) => Map<String, dynamic>.from(item)).toList();
    final count = items.fold<int>(0, (sum, item) => sum + ((item['quantity'] as int?) ?? 1));
    final total = items.fold<num>(
      0,
      (sum, item) => sum + ((item['price'] as num?) ?? 0) * ((item['quantity'] as int?) ?? 1),
    );
    return {
      'currency': '₸',
      'count': count,
      'total': total,
      'items': items,
      'from_favorites': const <Map<String, dynamic>>[],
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

  @override
  Future<void> dispose() => _cartChangesController.close();
}
