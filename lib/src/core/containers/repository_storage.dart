import 'package:package_info_plus/package_info_plus.dart';
import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/core/rest_client/src/dio_rest_client/src/interceptor/dio_interceptor.dart';
import 'package:sartoria/src/feature/auth/data/auth_remote_ds.dart';
import 'package:sartoria/src/feature/auth/data/auth_repository.dart';
import 'package:sartoria/src/feature/auth/database/auth_dao.dart';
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
import 'package:sartoria/src/feature/profile/data/profile_remote_ds.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';
import 'package:sartoria/src/feature/selection/data/selection_remote_ds.dart';
import 'package:sartoria/src/feature/selection/data/selection_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Storage of repositories, data sources and DAOs.
///
/// Feature-specific entries (auth, profile, ...) will be added here as the
/// app grows. Each getter is lazy via `??=` so unused features don't
/// instantiate.
abstract class IRepositoryStorage {
  IAuthDao get authDao;

  /// Network
  IRestClient get restClient;

  IAuthRepository get authRepository;

  IAuthRemoteDS get authRemoteDataSource;

  ICartRepository get cartRepository;

  ICartRemoteDS get cartRemoteDataSource;

  ICatalogRepository get catalogRepository;

  ICatalogRemoteDS get catalogRemoteDataSource;

  IFavoriteRepository get favoriteRepository;

  IFavoriteRemoteDS get favoriteRemoteDataSource;

  IHomeRepository get homeRepository;

  IHomeRemoteDS get homeRemoteDataSource;

  IProductRepository get productRepository;

  IProductRemoteDS get productRemoteDataSource;

  IProfileRepository get profileRepository;

  IProfileRemoteDS get profileRemoteDataSource;

  ISelectionRepository get selectionRepository;

  ISelectionRemoteDS get selectionRemoteDataSource;

  void close();
}

class RepositoryStorage implements IRepositoryStorage {
  RepositoryStorage({
    required this._sharedPreferences,
    required this._packageInfo,
    required this._apiBaseUrl,
  });

  final SharedPreferencesWithCache _sharedPreferences;
  final PackageInfo _packageInfo;
  final String _apiBaseUrl;

  IAuthDao? _authDao;
  IAuthRepository? _authRepository;
  IAuthRemoteDS? _authRemoteDataSource;
  IRestClient? _restClient;

  ICartRepository? _cartRepository;
  ICartRemoteDS? _cartRemoteDataSource;

  ICatalogRepository? _catalogRepository;
  ICatalogRemoteDS? _catalogRemoteDataSource;

  IFavoriteRepository? _favoriteRepository;
  IFavoriteRemoteDS? _favoriteRemoteDataSource;

  IHomeRepository? _homeRepository;
  IHomeRemoteDS? _homeRemoteDataSource;

  IProductRepository? _productRepository;
  IProductRemoteDS? _productRemoteDataSource;

  IProfileRepository? _profileRepository;
  IProfileRemoteDS? _profileRemoteDataSource;

  ISelectionRepository? _selectionRepository;
  ISelectionRemoteDS? _selectionRemoteDataSource;

  @override
  Future<void> close() async {
    await _authRepository?.dispose();
    await _cartRepository?.dispose();
    await _favoriteRepository?.dispose();
    _authRepository = null;
    _authRemoteDataSource = null;
    _authDao = null;
    _restClient = null;
    _cartRepository = null;
    _cartRemoteDataSource = null;
    _catalogRepository = null;
    _catalogRemoteDataSource = null;
    _favoriteRepository = null;
    _favoriteRemoteDataSource = null;
    _homeRepository = null;
    _homeRemoteDataSource = null;
    _productRepository = null;
    _productRemoteDataSource = null;
    _profileRepository = null;
    _profileRemoteDataSource = null;
    _selectionRepository = null;
    _selectionRemoteDataSource = null;
  }

  @override
  IAuthDao get authDao => _authDao ??= AuthDao(sharedPreferences: _sharedPreferences);

  @override
  IAuthRepository get authRepository =>
      _authRepository ??= AuthRepository(authDao: authDao, remoteDS: authRemoteDataSource);

  @override
  IAuthRemoteDS get authRemoteDataSource =>
      _authRemoteDataSource ??= AuthRemoteDS(restClient: restClient);

  @override
  ICartRepository get cartRepository => _cartRepository ??= CartRepositoryImpl(
    remoteDS: cartRemoteDataSource,
    authRepository: authRepository,
    profileRepository: profileRepository,
    sharedPreferences: _sharedPreferences,
  );

  @override
  ICartRemoteDS get cartRemoteDataSource =>
      _cartRemoteDataSource ??= CartRemoteDSImpl(restClient: restClient);

  @override
  ICatalogRepository get catalogRepository =>
      _catalogRepository ??= CatalogRepositoryImpl(remoteDS: catalogRemoteDataSource);

  @override
  ICatalogRemoteDS get catalogRemoteDataSource =>
      _catalogRemoteDataSource ??= CatalogRemoteDSImpl(restClient: restClient);

  @override
  IFavoriteRepository get favoriteRepository => _favoriteRepository ??= FavoriteRepositoryImpl(
    remoteDS: favoriteRemoteDataSource,
    authRepository: authRepository,
    sharedPreferences: _sharedPreferences,
  );

  @override
  IFavoriteRemoteDS get favoriteRemoteDataSource =>
      _favoriteRemoteDataSource ??= FavoriteRemoteDSImpl(restClient: restClient);

  @override
  IHomeRepository get homeRepository =>
      _homeRepository ??= HomeRepositoryImpl(remoteDS: homeRemoteDataSource);

  @override
  IHomeRemoteDS get homeRemoteDataSource =>
      _homeRemoteDataSource ??= HomeRemoteDSImpl(restClient: restClient);

  @override
  IProductRepository get productRepository => _productRepository ??= ProductRepositoryImpl(
    remoteDS: productRemoteDataSource,
    authRepository: authRepository,
  );

  @override
  IProductRemoteDS get productRemoteDataSource =>
      _productRemoteDataSource ??= ProductRemoteDSImpl(restClient: restClient);

  @override
  IProfileRepository get profileRepository => _profileRepository ??= ProfileRepositoryImpl(
    remoteDS: profileRemoteDataSource,
    authRepository: authRepository,
  );

  @override
  IProfileRemoteDS get profileRemoteDataSource =>
      _profileRemoteDataSource ??= ProfileRemoteDSImpl(restClient: restClient);

  @override
  ISelectionRepository get selectionRepository =>
      _selectionRepository ??= SelectionRepositoryImpl(remoteDS: selectionRemoteDataSource);

  @override
  ISelectionRemoteDS get selectionRemoteDataSource =>
      _selectionRemoteDataSource ??= SelectionRemoteDSImpl(restClient: restClient);

  @override
  IRestClient get restClient => _restClient ??= RestClientDio(
    baseUrl: _apiBaseUrl,
    dioClient: DioClient(
      baseUrl: _apiBaseUrl,
      interceptor: DioInterceptor(onUnauthorized: _notifySessionExpired),
      packageInfo: _packageInfo,
      getAccessToken: _getAccessToken,
    ),
  );

  String? _getAccessToken() => _authRepository?.accessToken;

  void _notifySessionExpired() {
    _authRepository?.notifySessionExpired();
  }
}
