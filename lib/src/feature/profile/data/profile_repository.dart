import 'package:sartoria/src/core/utils/extensions/integer_extension.dart';
import 'package:sartoria/src/core/utils/extensions/string_extension.dart';
import 'package:sartoria/src/core/utils/refined_logger.dart';
import 'package:sartoria/src/feature/auth/data/auth_repository.dart';
import 'package:sartoria/src/feature/auth/model/auth_response_dto.dart';
import 'package:sartoria/src/feature/auth/model/user_dto.dart';
import 'package:sartoria/src/feature/product/data/product_dto_mapper.dart';
import 'package:sartoria/src/feature/profile/data/profile_remote_ds.dart';
import 'package:sartoria/src/feature/profile/model/account_dto.dart';
import 'package:sartoria/src/feature/profile/model/account_order_dto.dart';
import 'package:sartoria/src/feature/profile/model/account_return_dto.dart';
import 'package:sartoria/src/feature/profile/model/club_dto.dart';

abstract interface class IProfileRepository {
  Future<Map<String, dynamic>> getProfileData();

  Future<UserDTO> updateProfile({
    String? name,
    String? lastName,
    String? email,
    String? birthDate,
    String? gender,
  });

  Future<PhoneCodeResponseDTO> sendNewPhoneCode({required String phone});

  Future<String> verifyNewPhoneCode({required String phone, required String code});

  Future<void> deleteAccount();

  Future<List<Map<String, dynamic>>> getAddresses();

  Future<Map<String, dynamic>> addAddress({required String label, required String address});

  Future<Map<String, dynamic>> updateAddress({
    required int id,
    required String label,
    required String address,
  });

  Future<void> deleteAddress(int id);

  Future<List<Map<String, dynamic>>> getOrders({String? state, int page = 1});

  Future<Map<String, dynamic>> getOrderDetail(String reference);

  Future<Map<String, dynamic>> cancelOrder(String reference);

  Future<List<Map<String, dynamic>>> getReturns();

  Future<Map<String, dynamic>> createReturn({
    required String orderReference,
    required List<CreateReturnItemDTO> items,
    required String reason,
    required String handover,
  });

  Future<void> submitReview({
    required String orderReference,
    required int itemId,
    required int rating,
    String? fit,
    String? body,
    String? photoPath,
  });

  Future<Map<String, dynamic>> getClubData();

  Future<List<Map<String, dynamic>>> getClubHistory({int page = 1});
}

final class ProfileRepositoryImpl implements IProfileRepository {
  const ProfileRepositoryImpl({required this._remoteDS, required this._authRepository});

  final IProfileRemoteDS _remoteDS;
  final IAuthRepository _authRepository;

  static const String _defaultClubBackgroundUrl =
      'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=900&q=80';

  @override
  Future<Map<String, dynamic>> getProfileData() async {
    final account = await _remoteDS.getAccount();
    _authRepository.updateCachedCustomer(account);

    ClubDTO? club;
    List<AccountOrderDTO> orders = const [];

    await Future.wait([
      _fetchClubSafely().then((value) => club = value),
      _fetchOrdersSafely().then((value) => orders = value),
    ]);

    return {
      'user_name': account.name ?? '',
      'last_name': account.lastName ?? '',
      'phone': (account.phone ?? '').formatAsPhone(),
      'email': account.email ?? '',
      'birthday': (account.birthDate ?? '').fromIsoBirthDate(),
      'gender': account.gender ?? '',
      'has_password': account.hasPassword == true,
      'loyalty': _mapClubToUi(club),
      'orders': orders.map(_mapOrderToUi).toList(),
      'stylist_online': false,
    };
  }

  @override
  Future<UserDTO> updateProfile({
    String? name,
    String? lastName,
    String? email,
    String? birthDate,
    String? gender,
  }) async {
    final body = <String, Object?>{};
    if (name != null) body['name'] = name.trim();
    if (lastName != null) body['last_name'] = lastName.trim().isEmpty ? null : lastName.trim();
    if (email != null) body['email'] = email.trim().isEmpty ? null : email.trim();
    if (birthDate != null) {
      final trimmed = birthDate.trim();
      body['birth_date'] = trimmed.isEmpty ? null : (trimmed.toIsoBirthDate() ?? trimmed);
    }
    if (gender != null && gender.trim().isNotEmpty) body['gender'] = gender.trim();

    final updated = await _remoteDS.updateAccount(body);
    _authRepository.updateCachedCustomer(updated);
    return updated;
  }

  @override
  Future<PhoneCodeResponseDTO> sendNewPhoneCode({required String phone}) {
    return _remoteDS.sendNewPhoneCode(phone: phone.toApiPhone());
  }

  @override
  Future<String> verifyNewPhoneCode({required String phone, required String code}) async {
    final apiPhone = phone.toApiPhone();
    final response = await _remoteDS.verifyNewPhoneCode(phone: apiPhone, code: code.trim());
    final token = response.token;
    if (token != null && token.isNotEmpty) {
      await _authRepository.updateSessionToken(token, customer: response.customer);
      try {
        await _authRepository.syncPushToken();
      } on Object catch (error, stackTrace) {
        logger.warn(
          'Failed to sync push token after phone change',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return (response.customer?.phone ?? apiPhone).formatAsPhone();
  }

  @override
  Future<void> deleteAccount() async {
    await _remoteDS.deleteAccount();
    await _authRepository.logout(revokeOnServer: false);
  }

  @override
  Future<List<Map<String, dynamic>>> getAddresses() async {
    final addresses = await _remoteDS.getAddresses();
    return addresses.map(_mapAddressToUi).toList();
  }

  @override
  Future<Map<String, dynamic>> addAddress({required String label, required String address}) async {
    final created = await _remoteDS.createAddress(label: label.trim(), address: address.trim());
    return _mapAddressToUi(created);
  }

  @override
  Future<Map<String, dynamic>> updateAddress({
    required int id,
    required String label,
    required String address,
  }) async {
    final updated = await _remoteDS.updateAddress(
      id: id,
      label: label.trim(),
      address: address.trim(),
    );
    return _mapAddressToUi(updated);
  }

  @override
  Future<void> deleteAddress(int id) => _remoteDS.deleteAddress(id);

  @override
  Future<List<Map<String, dynamic>>> getOrders({String? state, int page = 1}) async {
    final paginated = await _remoteDS.getOrders(state: state, page: page);
    return (paginated.data ?? const <AccountOrderDTO>[]).map(_mapOrderToUi).toList();
  }

  @override
  Future<Map<String, dynamic>> getOrderDetail(String reference) async {
    final detail = await _remoteDS.getOrderDetail(reference);
    return _mapOrderToUi(detail);
  }

  @override
  Future<Map<String, dynamic>> cancelOrder(String reference) async {
    final updated = await _remoteDS.cancelOrder(reference);
    return _mapOrderToUi(updated);
  }

  @override
  Future<List<Map<String, dynamic>>> getReturns() async {
    final returns = await _remoteDS.getReturns();
    return returns.map(_mapReturnToUi).toList();
  }

  @override
  Future<Map<String, dynamic>> createReturn({
    required String orderReference,
    required List<CreateReturnItemDTO> items,
    required String reason,
    required String handover,
  }) async {
    final created = await _remoteDS.createReturn(
      orderReference: orderReference,
      request: CreateReturnRequestDTO(items: items, reason: reason, handover: handover),
    );
    return _mapReturnToUi(created);
  }

  @override
  Future<void> submitReview({
    required String orderReference,
    required int itemId,
    required int rating,
    String? fit,
    String? body,
    String? photoPath,
  }) {
    return _remoteDS.submitReview(
      orderReference: orderReference,
      itemId: itemId,
      rating: rating,
      fit: fit,
      body: body,
      photoPath: photoPath,
    );
  }

  @override
  Future<Map<String, dynamic>> getClubData() async {
    final results = await Future.wait<Object?>([_fetchClubSafely(), _remoteDS.getClubHistory()]);
    final club = results[0] as ClubDTO?;
    final history = results[1] as PaginatedClubHistoryDTO?;
    final mapped = _mapClubToUi(club);
    mapped['transactions'] = (history?.data ?? const <ClubHistoryItemDTO>[])
        .map(_mapClubTransactionToUi)
        .toList();
    return mapped;
  }

  @override
  Future<List<Map<String, dynamic>>> getClubHistory({int page = 1}) async {
    final paginated = await _remoteDS.getClubHistory(page: page);
    return (paginated.data ?? const <ClubHistoryItemDTO>[]).map(_mapClubTransactionToUi).toList();
  }

  Future<ClubDTO?> _fetchClubSafely() async {
    try {
      return await _remoteDS.getClub();
    } on Object catch (error, stackTrace) {
      logger.warn('Failed to fetch club info', error: error, stackTrace: stackTrace);
      return null;
    }
  }

  Future<List<AccountOrderDTO>> _fetchOrdersSafely() async {
    try {
      final paginated = await _remoteDS.getOrders();
      return paginated.data ?? const [];
    } on Object catch (error, stackTrace) {
      logger.warn('Failed to fetch account orders', error: error, stackTrace: stackTrace);
      return const [];
    }
  }

  Map<String, dynamic> _mapAddressToUi(AccountAddressDTO dto) {
    return {
      'id': '${dto.id ?? ''}',
      'numeric_id': dto.id,
      'label': dto.label ?? '',
      'formatted': dto.address ?? '',
      'street': dto.address ?? '',
      'is_default': dto.isDefault == true,
    };
  }

  Map<String, dynamic> _mapOrderToUi(AccountOrderDTO dto) {
    final rawStatus = (dto.status ?? 'new').toLowerCase();
    final uiStatus = switch (rawStatus) {
      'completed' || 'delivered' => 'delivered',
      'cancelled' || 'canceled' => 'cancelled',
      'processing' || 'in_transit' => 'in_transit',
      _ => 'assembling',
    };
    final statusLabel = (dto.statusLabel != null && dto.statusLabel!.trim().isNotEmpty)
        ? dto.statusLabel!.trim()
        : switch (uiStatus) {
            'delivered' => 'Доставлен',
            'cancelled' => 'Отменён',
            'in_transit' => 'В работе',
            _ => 'Принят',
          };

    final reference = dto.reference ?? dto.orderNumber ?? dto.number ?? '${dto.id ?? ''}';
    final displayNumber = dto.number ?? dto.orderNumber ?? reference;
    final currency = formatCurrencySymbol(dto.currency);
    final createdDate = (dto.createdAt ?? '').formatAsAlmatyDate();
    final createdDateTime = (dto.createdAt ?? '').formatAsAlmatyDateTime();
    final items = (dto.items ?? const <AccountOrderItemDTO>[])
        .map((item) => _mapOrderItemToUi(item, fallbackCurrency: currency))
        .toList();
    final firstImage = items.isNotEmpty ? '${items.first['image_url'] ?? ''}' : '';
    final rawSteps =
        dto.history ?? dto.timeline ?? dto.statusHistory ?? const <AccountOrderStatusStepDTO>[];
    final timeline = rawSteps.isNotEmpty
        ? rawSteps.map(_mapTimelineStepToUi).toList()
        : _buildDefaultTimeline(uiStatus: uiStatus, createdDateTime: createdDateTime);

    final hasReviewableItem = items.any((item) => item['can_review'] == true);
    final resolvedAddress = dto.recipient?.address ?? dto.address ?? '';
    final resolvedName = dto.recipient?.name ?? dto.name ?? '';
    final resolvedPhone = dto.recipient?.phone ?? dto.phone ?? '';
    final resolvedComment = dto.recipient?.comment ?? dto.comment ?? '';

    return {
      'id': reference,
      'reference': reference,
      'order_number': displayNumber,
      'status': uiStatus,
      'raw_status': rawStatus,
      'status_title': statusLabel,
      'status_subtitle': createdDate,
      'detail_title': statusLabel,
      'detail_subtitle': createdDateTime,
      'image_url': firstImage,
      'total': dto.total ?? 0,
      'delivery_fee': dto.deliveryFee ?? 0,
      'currency': currency,
      'delivery_method': 'courier',
      'address': resolvedAddress,
      'recipient': resolvedName,
      'phone': resolvedPhone.formatAsPhone(),
      'comment': resolvedComment,
      'can_cancel': dto.canCancel ?? (uiStatus == 'assembling'),
      'can_return': dto.canReturn ?? (uiStatus == 'delivered'),
      'can_review': hasReviewableItem,
      'return_until': dto.returnUntil != null && dto.returnUntil!.isNotEmpty
          ? dto.returnUntil!.formatAsAlmatyDate()
          : '',
      'timeline': timeline,
      'items': items,
    };
  }

  Map<String, dynamic> _mapOrderItemToUi(
    AccountOrderItemDTO item, {
    required String fallbackCurrency,
  }) {
    return {
      'id': '${item.id ?? ''}',
      'numeric_id': item.id,
      'variant_id': item.variantId,
      'product_slug': item.productSlug,
      'title': item.name ?? item.title ?? '',
      'sku': item.sku ?? '',
      'size': item.size ?? '',
      'color': item.color ?? '',
      'price': item.price ?? item.total ?? 0,
      'quantity': item.quantity ?? 1,
      'currency': formatCurrencySymbol(item.currency ?? fallbackCurrency),
      'image_url': item.imageUrl ?? '',
      'returnable_quantity': item.returnableQuantity ?? item.quantity ?? 1,
      'can_review': item.canReview ?? false,
      'rating': item.rating,
    };
  }

  Map<String, dynamic> _mapTimelineStepToUi(AccountOrderStatusStepDTO step) {
    final timestamp = step.at ?? step.createdAt ?? '';
    final subtitle = (step.subtitle != null && step.subtitle!.isNotEmpty)
        ? step.subtitle!
        : timestamp.formatAsAlmatyDateTime();
    return {
      'title': step.title ?? step.label ?? step.status ?? '',
      'subtitle': subtitle,
      'state': step.state ?? 'completed',
    };
  }

  List<Map<String, dynamic>> _buildDefaultTimeline({
    required String uiStatus,
    required String createdDateTime,
  }) {
    return [
      {
        'title': 'Принят',
        'subtitle': createdDateTime,
        'state': uiStatus == 'assembling' ? 'current' : 'completed',
      },
      {
        'title': 'В работе',
        'subtitle': '',
        'state': uiStatus == 'in_transit'
            ? 'current'
            : uiStatus == 'delivered'
            ? 'completed'
            : 'upcoming',
      },
      {
        'title': 'Доставлен',
        'subtitle': '',
        'state': uiStatus == 'delivered' ? 'completed' : 'upcoming',
      },
    ];
  }

  Map<String, dynamic> _mapReturnToUi(AccountReturnDTO dto) {
    final rawStatus = (dto.status ?? 'requested').toLowerCase();
    final statusLabel = (dto.statusLabel != null && dto.statusLabel!.trim().isNotEmpty)
        ? dto.statusLabel!.trim()
        : switch (rawStatus) {
            'checking' => 'Проверяем вещь',
            'refunded' => 'Деньги вернули',
            'rejected' => 'В возврате отказано',
            _ => 'Возврат оформлен',
          };
    final currency = formatCurrencySymbol(dto.currency);
    final items = (dto.items ?? const <AccountOrderItemDTO>[])
        .map((item) => _mapOrderItemToUi(item, fallbackCurrency: currency))
        .toList();

    return {
      'id': dto.reference ?? '${dto.id ?? ''}',
      'reference': dto.reference ?? '${dto.id ?? ''}',
      'order_number': dto.orderReference ?? dto.reference ?? '${dto.id ?? ''}',
      'status': rawStatus == 'rejected' ? 'cancelled' : rawStatus,
      'status_title': statusLabel,
      'status_subtitle': (dto.createdAt ?? '').formatAsAlmatyDate(),
      'total': dto.refundAmount ?? dto.total ?? 0,
      'currency': currency,
      'image_url': items.isNotEmpty ? '${items.first['image_url'] ?? ''}' : '',
      'items': items,
    };
  }

  Map<String, dynamic> _mapClubToUi(ClubDTO? club) {
    final currency = formatCurrencySymbol(club?.currency);
    final currentTierName = club?.level?.name ?? '';
    final nextTierName = club?.nextLevel?.name ?? '';
    final rawProgress = (club?.progress ?? 0).toDouble();
    final normalizedProgress = rawProgress > 1 ? (rawProgress / 100).clamp(0.0, 1.0) : rawProgress;

    final tiers = (club?.levels ?? const <ClubLevelDTO>[]).map((level) {
      final minTotal = level.minTotal;
      final cashback = level.cashbackPercent;
      final perks = level.perks ?? const <String>[];

      String description;
      if (minTotal == null) {
        description = 'Условия уточняются';
      } else {
        final parts = <String>[
          'от ${minTotal.thousandFormat()} $currency',
          if (cashback != null) '${cashback.toInt()} % бонусами',
          ...perks,
        ];
        description = parts.join(' · ');
      }

      return {
        'name': level.name ?? '',
        'description': description,
        'is_current': level.name != null && level.name == currentTierName,
      };
    }).toList();

    return {
      'club_name': 'Elemento Club',
      'tier': currentTierName,
      'next_tier': nextTierName,
      'tier_progress': normalizedProgress,
      'bonuses': club?.balance ?? 0,
      'purchases': club?.purchases ?? 0,
      'next_tier_remaining': club?.remaining ?? 0,
      'cashback_percent': (club?.level?.cashbackPercent ?? 0).toInt(),
      'perks': club?.level?.perks ?? const <String>[],
      'expiring_bonuses': club?.expiringBonuses ?? 0,
      'expiring_date': (club?.expiringDate ?? '').formatAsAlmatyDate(),
      'currency': currency,
      'background_url': _defaultClubBackgroundUrl,
      'tiers': tiers,
    };
  }

  Map<String, dynamic> _mapClubTransactionToUi(ClubHistoryItemDTO item) {
    return {
      'id': '${item.id ?? ''}',
      'title': item.title ?? '',
      'date': (item.createdAt ?? '').formatAsAlmatyDate(),
      'amount': item.amount ?? 0,
    };
  }
}
