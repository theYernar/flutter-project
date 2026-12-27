import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/constant/localization/localization.dart';
import 'package:sartoria/src/core/containers/repository_storage.dart';
import 'package:sartoria/src/core/presentation/scopes/repository_scope.dart';
import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/app/bloc/locale_cubit.dart';
import 'package:sartoria/src/feature/auth/data/auth_remote_ds.dart';
import 'package:sartoria/src/feature/auth/data/auth_repository.dart';
import 'package:sartoria/src/feature/auth/database/auth_dao.dart';
import 'package:sartoria/src/feature/auth/model/app_settings_dto.dart';
import 'package:sartoria/src/feature/auth/model/auth_response_dto.dart';
import 'package:sartoria/src/feature/auth/model/user_dto.dart';
import 'package:sartoria/src/feature/cart/data/cart_remote_ds.dart';
import 'package:sartoria/src/feature/cart/data/cart_repository.dart';
import 'package:sartoria/src/feature/catalog/data/catalog_remote_ds.dart';
import 'package:sartoria/src/feature/catalog/data/catalog_repository.dart';
import 'package:sartoria/src/feature/favorite/data/favorite_remote_ds.dart';
import 'package:sartoria/src/feature/favorite/data/favorite_repository.dart';
import 'package:sartoria/src/feature/home/data/home_remote_ds.dart';
import 'package:sartoria/src/feature/home/data/home_repository.dart';
import 'package:sartoria/src/feature/product/data/product_remote_ds.dart';
import 'package:sartoria/src/feature/product/data/product_repository.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_orders_cubit.dart';
import 'package:sartoria/src/feature/profile/data/profile_mock_data.dart';
import 'package:sartoria/src/feature/profile/data/profile_remote_ds.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';
import 'package:sartoria/src/feature/profile/model/account_return_dto.dart';
import 'package:sartoria/src/feature/selection/data/selection_remote_ds.dart';
import 'package:sartoria/src/feature/selection/data/selection_repository.dart';

final class FakeAuthRepository implements IAuthRepository {
  FakeAuthRepository({
    this.authenticated = true,
    this.smsAuthEnabled = true,
    this.userName = 'Айгерим',
    this.invalidOtpCode = '4821',
  });

  bool authenticated;
  bool smsAuthEnabled;
  String? userName;
  final String invalidOtpCode;
  final StreamController<void> _controller = StreamController<void>.broadcast();
  UserDTO? _customer;
  int syncGuestListsCalls = 0;
  List<Map<String, dynamic>> lastSyncedCart = const [];
  List<String> lastSyncedFavorites = const [];
  List<String> lastSyncedLooks = const [];

  @override
  bool get isAuthenticated => authenticated;

  @override
  String? get accessToken => authenticated ? 'test-token' : null;

  @override
  String? get currentUserName => _customer?.name ?? userName;

  @override
  UserDTO? get currentCustomer => _customer ?? UserDTO(id: 1, name: userName);

  @override
  AppSettingsDTO? get cachedSettings =>
      AppSettingsDTO(signIn: AppSignInSettingsDTO(sms: smsAuthEnabled, password: true));

  @override
  bool get isSmsAuthEnabled => smsAuthEnabled;

  @override
  Stream<void> get sessionExpired => _controller.stream;

  @override
  Future<AppSettingsDTO?> getSettings({bool forceRefresh = false}) async => cachedSettings;

  @override
  Future<PhoneCodeResponseDTO> sendPhoneCode({required String phone}) async {
    return PhoneCodeResponseDTO(resendIn: 45, codeLength: 4, phone: phone);
  }

  @override
  Future<PhoneVerifyResponseDTO> verifyPhoneCode({
    required String phone,
    required String code,
  }) async {
    if (code == invalidOtpCode) {
      throw const CustomBackendException(
        message: 'Код не подошёл. Проверьте SMS или запросите новый',
        cause: {
          'errors': {
            'code': ['Код не подошёл. Проверьте SMS или запросите новый'],
          },
        },
        statusCode: 422,
      );
    }
    authenticated = true;
    return PhoneVerifyResponseDTO(
      registered: true,
      token: 'test-token',
      customer: UserDTO(id: 1, name: userName, phone: phone),
    );
  }

  @override
  Future<AuthResponseDTO> registerWithPhone({
    required String registrationToken,
    required String name,
    bool terms = true,
  }) async {
    authenticated = true;
    userName = name;
    return AuthResponseDTO(
      token: 'test-token',
      customer: UserDTO(id: 1, name: name),
    );
  }

  @override
  Future<AuthResponseDTO> loginWithPassword({
    required String channel,
    String? phone,
    String? email,
    required String password,
  }) async {
    authenticated = true;
    return AuthResponseDTO(
      token: 'test-token',
      customer: UserDTO(id: 1, name: userName, phone: phone, email: email),
    );
  }

  @override
  Future<AuthResponseDTO> registerWithPassword({
    required String channel,
    String? phone,
    String? email,
    required String password,
    String? name,
    String? gender,
  }) async {
    authenticated = true;
    userName = name ?? userName;
    return AuthResponseDTO(
      token: 'test-token',
      customer: UserDTO(id: 1, name: userName, phone: phone, email: email),
    );
  }

  @override
  Future<void> syncGuestLists({
    required List<Map<String, dynamic>> cart,
    required List<String> favorites,
    required List<String> looks,
  }) async {
    syncGuestListsCalls += 1;
    lastSyncedCart = cart;
    lastSyncedFavorites = favorites;
    lastSyncedLooks = looks;
  }

  @override
  Future<void> updateSessionToken(String token, {UserDTO? customer}) async {
    authenticated = true;
    if (customer != null) _customer = customer;
  }

  @override
  void updateCachedCustomer(UserDTO customer) {
    _customer = customer;
  }

  @override
  Future<void> logout({bool revokeOnServer = true}) async {
    authenticated = false;
  }

  @override
  void notifySessionExpired() {
    if (!_controller.isClosed) _controller.add(null);
  }

  @override
  Future<void> dispose() => _controller.close();
}

final class FakeProfileRepository implements IProfileRepository {
  FakeProfileRepository({
    Map<String, dynamic>? data,
    List<Map<String, dynamic>>? addresses,
    this._clubHistory,
  }) : _data = data ?? profileMockData,
       _addresses = addresses ?? const [];

  final Map<String, dynamic> _data;
  final List<Map<String, dynamic>> _addresses;
  final List<Map<String, dynamic>>? _clubHistory;

  @override
  Future<Map<String, dynamic>> getProfileData() async => _data;

  @override
  Future<UserDTO> updateProfile({
    String? name,
    String? lastName,
    String? email,
    String? birthDate,
    String? gender,
  }) async {
    return UserDTO(
      id: 1,
      name: name ?? '${_data['user_name'] ?? ''}',
      lastName: lastName,
      email: email,
      birthDate: birthDate,
      gender: gender,
    );
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String password,
    required String passwordConfirmation,
  }) async {}

  @override
  Future<PhoneCodeResponseDTO> sendNewPhoneCode({required String phone}) async {
    return PhoneCodeResponseDTO(resendIn: 45, codeLength: 4, phone: phone);
  }

  @override
  Future<String> verifyNewPhoneCode({required String phone, required String code}) async => phone;

  @override
  Future<void> deleteAccount() async {}

  @override
  Future<List<Map<String, dynamic>>> getAddresses() async => _addresses;

  @override
  Future<Map<String, dynamic>> addAddress({required String label, required String address}) async {
    return {'id': '1', 'label': label, 'formatted': address};
  }

  @override
  Future<Map<String, dynamic>> updateAddress({
    required int id,
    required String label,
    required String address,
  }) async {
    return {'id': '$id', 'label': label, 'formatted': address};
  }

  @override
  Future<void> deleteAddress(int id) async {}

  @override
  Future<List<Map<String, dynamic>>> getOrders({String? state, int page = 1}) async {
    final orders = (_data['orders'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    if (state == 'active') {
      return orders.where((o) => !ProfileOrdersStateX.isCompletedOrder(o)).toList();
    }
    if (state == 'finished') {
      return orders.where(ProfileOrdersStateX.isCompletedOrder).toList();
    }
    return orders;
  }

  @override
  Future<Map<String, dynamic>> getOrderDetail(String reference) async {
    final orders = (_data['orders'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    for (final order in orders) {
      final ref = '${order['reference'] ?? order['order_number'] ?? order['id'] ?? ''}';
      if (ref == reference) {
        return order;
      }
    }
    return orders.isNotEmpty ? orders.first : <String, dynamic>{'order_number': reference};
  }

  @override
  Future<Map<String, dynamic>> cancelOrder(String reference) async {
    final detail = await getOrderDetail(reference);
    return {...detail, 'status': 'cancelled', 'is_active': false, 'can_cancel': false};
  }

  @override
  Future<List<Map<String, dynamic>>> getReturns() async {
    return (_data['returns'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
  }

  @override
  Future<Map<String, dynamic>> createReturn({
    required String orderReference,
    required List<CreateReturnItemDTO> items,
    required String reason,
    required String handover,
  }) async {
    return {'reference': 'RET-1', 'status': 'requested'};
  }

  @override
  Future<void> submitReview({
    required String orderReference,
    required int itemId,
    required int rating,
    String? fit,
    String? body,
    String? photoPath,
  }) async {}

  @override
  Future<Map<String, dynamic>> getClubData() async {
    return _data['loyalty'] as Map<String, dynamic>? ?? const <String, dynamic>{};
  }

  @override
  Future<List<Map<String, dynamic>>> getClubHistory({int page = 1}) async {
    if (_clubHistory != null) return _clubHistory;
    final loyalty = _data['loyalty'] as Map<String, dynamic>? ?? const <String, dynamic>{};
    return (loyalty['transactions'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
  }
}

final class FakeRepositoryStorage implements IRepositoryStorage {
  FakeRepositoryStorage({IAuthRepository? authRepository, IProfileRepository? profileRepository})
    : _authRepository = authRepository ?? FakeAuthRepository(),
      _profileRepository = profileRepository ?? FakeProfileRepository();

  final IAuthRepository _authRepository;
  final IProfileRepository _profileRepository;

  @override
  IAuthRepository get authRepository => _authRepository;

  @override
  IProfileRepository get profileRepository => _profileRepository;

  @override
  void close() {}

  @override
  IAuthDao get authDao => throw UnimplementedError();

  @override
  IRestClient get restClient => throw UnimplementedError();

  @override
  IAuthRemoteDS get authRemoteDataSource => throw UnimplementedError();

  @override
  ICartRepository get cartRepository => throw UnimplementedError();

  @override
  ICartRemoteDS get cartRemoteDataSource => throw UnimplementedError();

  @override
  ICatalogRepository get catalogRepository => throw UnimplementedError();

  @override
  ICatalogRemoteDS get catalogRemoteDataSource => throw UnimplementedError();

  @override
  IFavoriteRepository get favoriteRepository => throw UnimplementedError();

  @override
  IFavoriteRemoteDS get favoriteRemoteDataSource => throw UnimplementedError();

  @override
  IHomeRepository get homeRepository => throw UnimplementedError();

  @override
  IHomeRemoteDS get homeRemoteDataSource => throw UnimplementedError();

  @override
  IProductRepository get productRepository => throw UnimplementedError();

  @override
  IProductRemoteDS get productRemoteDataSource => throw UnimplementedError();

  @override
  IProfileRemoteDS get profileRemoteDataSource => throw UnimplementedError();

  @override
  ISelectionRepository get selectionRepository => throw UnimplementedError();

  @override
  ISelectionRemoteDS get selectionRemoteDataSource => throw UnimplementedError();
}

Widget wrapWithTestApp(
  Widget child, {
  IAuthRepository? authRepository,
  IProfileRepository? profileRepository,
  AppBloc? appBloc,
  LocaleCubit? localeCubit,
}) {
  Widget content = MaterialApp(
    locale: const Locale('ru'),
    theme: AppTheme.light,
    localizationsDelegates: Localization.localizationDelegates,
    supportedLocales: Localization.supportedLocales,
    home: child,
  );

  if (appBloc != null || localeCubit != null) {
    content = MultiBlocProvider(
      providers: [
        if (appBloc != null) BlocProvider<AppBloc>.value(value: appBloc),
        if (localeCubit != null) BlocProvider<LocaleCubit>.value(value: localeCubit),
      ],
      child: localeCubit != null
          ? BlocBuilder<LocaleCubit, Locale>(
              builder: (_, locale) => MaterialApp(
                locale: locale,
                theme: AppTheme.light,
                localizationsDelegates: Localization.localizationDelegates,
                supportedLocales: Localization.supportedLocales,
                home: child,
              ),
            )
          : content,
    );
  }

  return RepositoryScope(
    create: (_) =>
        FakeRepositoryStorage(authRepository: authRepository, profileRepository: profileRepository),
    child: content,
  );
}
