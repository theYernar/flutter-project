import 'package:dio/dio.dart';
import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/auth/model/auth_response_dto.dart';
import 'package:sartoria/src/feature/auth/model/user_dto.dart';
import 'package:sartoria/src/feature/profile/model/account_dto.dart';
import 'package:sartoria/src/feature/profile/model/account_order_dto.dart';
import 'package:sartoria/src/feature/profile/model/account_return_dto.dart';
import 'package:sartoria/src/feature/profile/model/club_dto.dart';

abstract interface class IProfileRemoteDS {
  Future<UserDTO> getAccount();

  Future<UserDTO> updateAccount(Map<String, Object?> body);

  Future<void> changePassword({
    required String currentPassword,
    required String password,
    required String passwordConfirmation,
  });

  Future<PhoneCodeResponseDTO> sendNewPhoneCode({required String phone});

  Future<AuthResponseDTO> verifyNewPhoneCode({required String phone, required String code});

  Future<List<AccountNotificationTopicDTO>> getNotifications();

  Future<List<AccountNotificationTopicDTO>> updateNotifications(Map<String, bool> changes);

  Future<void> deleteAccount();

  Future<List<AccountAddressDTO>> getAddresses();

  Future<AccountAddressDTO> createAddress({required String label, required String address});

  Future<AccountAddressDTO> updateAddress({
    required int id,
    required String label,
    required String address,
  });

  Future<void> deleteAddress(int id);

  Future<PaginatedAccountOrdersDTO> getOrders({String? state, int page = 1});

  Future<AccountOrderDTO> getOrderDetail(String reference);

  Future<AccountOrderDTO> cancelOrder(String reference);

  Future<AccountReturnDTO> createReturn({
    required String orderReference,
    required CreateReturnRequestDTO request,
  });

  Future<List<AccountReturnDTO>> getReturns();

  Future<AccountReturnDTO> getReturnDetail(String reference);

  Future<void> submitReview({
    required String orderReference,
    required int itemId,
    required int rating,
    String? fit,
    String? body,
    String? photoPath,
  });

  Future<ClubDTO?> getClub();

  Future<PaginatedClubHistoryDTO> getClubHistory({int page = 1});
}

final class ProfileRemoteDSImpl implements IProfileRemoteDS {
  const ProfileRemoteDSImpl({required this.restClient});

  final IRestClient restClient;

  @override
  Future<UserDTO> getAccount() async {
    final response = await restClient.get('/api/v1/account');
    return UserDTO.fromJson(response);
  }

  @override
  Future<UserDTO> updateAccount(Map<String, Object?> body) async {
    final response = await restClient.patch('/api/v1/account', body: body);
    return UserDTO.fromJson(response);
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String password,
    required String passwordConfirmation,
  }) async {
    await restClient.put(
      '/api/v1/account/password',
      body: {
        'current_password': currentPassword,
        'password': password,
        'password_confirmation': passwordConfirmation,
      },
    );
  }

  @override
  Future<PhoneCodeResponseDTO> sendNewPhoneCode({required String phone}) async {
    final response = await restClient.post('/api/v1/account/phone', body: {'phone': phone});
    return PhoneCodeResponseDTO.fromJson(response);
  }

  @override
  Future<AuthResponseDTO> verifyNewPhoneCode({required String phone, required String code}) async {
    final response = await restClient.post(
      '/api/v1/account/phone/verify',
      body: {'phone': phone, 'code': code},
    );
    return AuthResponseDTO.fromJson(response);
  }

  @override
  Future<List<AccountNotificationTopicDTO>> getNotifications() async {
    try {
      final response = await restClient.get('/api/v1/account/notifications');
      final list = response['data'] as List<dynamic>? ?? const [];
      return list
          .whereType<Map<String, dynamic>>()
          .map(AccountNotificationTopicDTO.fromJson)
          .toList();
    } on Object catch (error) {
      if (isNotFoundError(error)) return const [];
      rethrow;
    }
  }

  @override
  Future<List<AccountNotificationTopicDTO>> updateNotifications(Map<String, bool> changes) async {
    final response = await restClient.patch('/api/v1/account/notifications', body: changes);
    final list = response['data'] as List<dynamic>? ?? const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(AccountNotificationTopicDTO.fromJson)
        .toList();
  }

  @override
  Future<void> deleteAccount() async {
    await restClient.delete('/api/v1/account', body: const {'understood': true});
  }

  @override
  Future<List<AccountAddressDTO>> getAddresses() async {
    final response = await restClient.get('/api/v1/account/addresses');
    final list = response['data'] as List<dynamic>? ?? const [];
    return list.whereType<Map<String, dynamic>>().map(AccountAddressDTO.fromJson).toList();
  }

  @override
  Future<AccountAddressDTO> createAddress({required String label, required String address}) async {
    final response = await restClient.post(
      '/api/v1/account/addresses',
      body: {'label': label, 'address': address},
    );
    return AccountAddressDTO.fromJson(response);
  }

  @override
  Future<AccountAddressDTO> updateAddress({
    required int id,
    required String label,
    required String address,
  }) async {
    final response = await restClient.put(
      '/api/v1/account/addresses/$id',
      body: {'label': label, 'address': address},
    );
    return AccountAddressDTO.fromJson(response);
  }

  @override
  Future<void> deleteAddress(int id) async {
    await restClient.delete('/api/v1/account/addresses/$id');
  }

  @override
  Future<PaginatedAccountOrdersDTO> getOrders({String? state, int page = 1}) async {
    final response = await restClient.get(
      '/api/v1/account/orders',
      queryParams: {'page': page, if (state != null && state.isNotEmpty) 'state': state},
      returnFullData: true,
    );
    return PaginatedAccountOrdersDTO.fromJson(response);
  }

  @override
  Future<AccountOrderDTO> getOrderDetail(String reference) async {
    final response = await restClient.get('/api/v1/account/orders/$reference');
    return AccountOrderDTO.fromJson(response);
  }

  @override
  Future<AccountOrderDTO> cancelOrder(String reference) async {
    final response = await restClient.post(
      '/api/v1/account/orders/$reference/cancel',
      body: const <String, Object?>{},
    );
    return AccountOrderDTO.fromJson(response);
  }

  @override
  Future<AccountReturnDTO> createReturn({
    required String orderReference,
    required CreateReturnRequestDTO request,
  }) async {
    final response = await restClient.post(
      '/api/v1/account/orders/$orderReference/returns',
      body: request.toJson(),
    );
    return AccountReturnDTO.fromJson(response);
  }

  @override
  Future<List<AccountReturnDTO>> getReturns() async {
    try {
      final response = await restClient.get('/api/v1/account/returns');
      final list = response['data'] as List<dynamic>? ?? const [];
      return list.whereType<Map<String, dynamic>>().map(AccountReturnDTO.fromJson).toList();
    } on Object catch (error) {
      if (isNotFoundError(error)) return const [];
      rethrow;
    }
  }

  @override
  Future<AccountReturnDTO> getReturnDetail(String reference) async {
    final response = await restClient.get('/api/v1/account/returns/$reference');
    return AccountReturnDTO.fromJson(response);
  }

  @override
  Future<void> submitReview({
    required String orderReference,
    required int itemId,
    required int rating,
    String? fit,
    String? body,
    String? photoPath,
  }) async {
    final path = '/api/v1/account/orders/$orderReference/items/$itemId/review';
    if (photoPath != null && photoPath.isNotEmpty) {
      final formData = FormData.fromMap({
        'rating': rating,
        if (fit != null && fit.isNotEmpty) 'fit': fit,
        if (body != null && body.trim().isNotEmpty) 'body': body.trim(),
        'photo': await MultipartFile.fromFile(photoPath),
      });
      await restClient.post(path, body: formData);
      return;
    }

    await restClient.post(
      path,
      body: {
        'rating': rating,
        if (fit != null && fit.isNotEmpty) 'fit': fit,
        if (body != null && body.trim().isNotEmpty) 'body': body.trim(),
      },
    );
  }

  @override
  Future<ClubDTO?> getClub() async {
    try {
      final response = await restClient.get('/api/v1/account/club');
      return ClubDTO.fromJson(response);
    } on Object catch (error) {
      if (isNotFoundError(error)) return null;
      rethrow;
    }
  }

  @override
  Future<PaginatedClubHistoryDTO> getClubHistory({int page = 1}) async {
    try {
      final response = await restClient.get(
        '/api/v1/account/club/history',
        queryParams: {'page': page},
        returnFullData: true,
      );
      return PaginatedClubHistoryDTO.fromJson(response);
    } on Object catch (error) {
      if (isNotFoundError(error)) {
        return const PaginatedClubHistoryDTO(currentPage: 1, lastPage: 1, total: 0, data: []);
      }
      rethrow;
    }
  }
}
