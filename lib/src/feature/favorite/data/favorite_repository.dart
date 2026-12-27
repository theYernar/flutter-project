import 'dart:convert';

import 'package:sartoria/src/feature/auth/data/auth_repository.dart';
import 'package:sartoria/src/feature/favorite/data/favorite_remote_ds.dart';
import 'package:sartoria/src/feature/home/model/editorial_dto.dart';
import 'package:sartoria/src/feature/product/data/product_dto_mapper.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class IFavoriteRepository {
  Future<Map<String, dynamic>> getFavorites();

  Future<void> addFavorite(String slug, {Map<String, dynamic>? itemPreview});

  Future<void> removeFavorite(String slug);

  Future<void> addLook(String slug, {Map<String, dynamic>? lookPreview});

  Future<void> removeLook(String slug);

  bool isFavorite(String slug);

  List<String> get guestFavoriteSlugs;

  List<String> get guestLookSlugs;

  Future<void> clearGuestLists();
}

final class FavoriteRepositoryImpl implements IFavoriteRepository {
  FavoriteRepositoryImpl({
    required this._remoteDS,
    required this._authRepository,
    this._sharedPreferences,
  });

  static const String _guestFavoritesKey = 'guest_favorite_items_v1';
  static const String _guestLooksKey = 'guest_favorite_looks_v1';

  final IFavoriteRemoteDS _remoteDS;
  final IAuthRepository _authRepository;
  final SharedPreferencesWithCache? _sharedPreferences;

  Map<String, Map<String, dynamic>>? _guestFavorites;
  Map<String, Map<String, dynamic>>? _guestLooks;
  final Set<String> _cachedFavoriteSlugs = <String>{};

  Map<String, Map<String, dynamic>> _ensureGuestFavorites() {
    final existing = _guestFavorites;
    if (existing != null) return existing;
    _guestFavorites = _loadMapCache(_guestFavoritesKey);
    return _guestFavorites!;
  }

  Map<String, Map<String, dynamic>> _ensureGuestLooks() {
    final existing = _guestLooks;
    if (existing != null) return existing;
    _guestLooks = _loadMapCache(_guestLooksKey);
    return _guestLooks!;
  }

  Map<String, Map<String, dynamic>> _loadMapCache(String key) {
    final raw = _sharedPreferences?.getString(key);
    if (raw == null || raw.isEmpty) return <String, Map<String, dynamic>>{};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        final result = <String, Map<String, dynamic>>{};
        for (final entry in decoded.entries) {
          if (entry.value is Map<String, dynamic>) {
            result[entry.key] = Map<String, dynamic>.from(entry.value as Map<String, dynamic>);
          }
        }
        return result;
      }
    } on Object {
      // Ignore corrupted local cache.
    }
    return <String, Map<String, dynamic>>{};
  }

  Future<void> _persistMapCache(String key, Map<String, Map<String, dynamic>> data) async {
    final prefs = _sharedPreferences;
    if (prefs == null) return;
    if (data.isEmpty) {
      await prefs.remove(key);
      return;
    }
    await prefs.setString(key, jsonEncode(data));
  }

  @override
  Future<Map<String, dynamic>> getFavorites() async {
    if (!_authRepository.isAuthenticated) {
      final items = _ensureGuestFavorites().values.map(Map<String, dynamic>.from).toList();
      final looks = _ensureGuestLooks().values.map(Map<String, dynamic>.from).toList();
      return {'items': items, 'looks': looks};
    }

    final results = await Future.wait<Object>([
      _remoteDS.getAccountFavorites(),
      _remoteDS.getAccountLooks(),
    ]);

    final products = results[0] as List<ProductDTO>;
    final editorials = results[1] as List<EditorialDTO>;

    _cachedFavoriteSlugs
      ..clear()
      ..addAll(products.map((p) => p.slug ?? '').where((s) => s.isNotEmpty));

    final mappedItems = products.map((dto) {
      final card = productCardMapFromDto(dto);
      final hasSale = card['sale_price'] != null;
      return {
        ...card,
        'is_favorite': true,
        'price_dropped': hasSale,
        'price': dto.price ?? card['price'],
      };
    }).toList();

    final mappedLooks = editorials.map((editorial) {
      final slug = editorial.slug ?? '';
      return <String, dynamic>{
        'id': slug,
        'slug': slug,
        'title': editorial.title ?? '',
        'subtitle': editorial.excerpt ?? '',
        'price': 0,
        'currency': '₸',
        'image_url': editorial.coverUrl ?? '',
        'kind': editorial.kind ?? 'lookbook',
      };
    }).toList();

    return {'items': mappedItems, 'looks': mappedLooks};
  }

  @override
  Future<void> addFavorite(String slug, {Map<String, dynamic>? itemPreview}) async {
    final normalized = slug.trim();
    if (normalized.isEmpty) return;

    if (_authRepository.isAuthenticated) {
      await _remoteDS.addFavorite(normalized);
      _cachedFavoriteSlugs.add(normalized);
      return;
    }

    final cache = _ensureGuestFavorites();
    final preview = itemPreview ?? const <String, dynamic>{};
    cache[normalized] = {...preview, 'id': normalized, 'slug': normalized, 'is_favorite': true};
    await _persistMapCache(_guestFavoritesKey, cache);
  }

  @override
  Future<void> removeFavorite(String slug) async {
    final normalized = slug.trim();
    if (normalized.isEmpty) return;

    if (_authRepository.isAuthenticated) {
      await _remoteDS.removeFavorite(normalized);
      _cachedFavoriteSlugs.remove(normalized);
      return;
    }

    final cache = _ensureGuestFavorites();
    cache.remove(normalized);
    await _persistMapCache(_guestFavoritesKey, cache);
  }

  @override
  Future<void> addLook(String slug, {Map<String, dynamic>? lookPreview}) async {
    final normalized = slug.trim();
    if (normalized.isEmpty) return;

    if (_authRepository.isAuthenticated) {
      await _remoteDS.addLook(normalized);
      return;
    }

    final cache = _ensureGuestLooks();
    final preview = lookPreview ?? const <String, dynamic>{};
    cache[normalized] = {...preview, 'id': normalized, 'slug': normalized};
    await _persistMapCache(_guestLooksKey, cache);
  }

  @override
  Future<void> removeLook(String slug) async {
    final normalized = slug.trim();
    if (normalized.isEmpty) return;

    if (_authRepository.isAuthenticated) {
      await _remoteDS.removeLook(normalized);
      return;
    }

    final cache = _ensureGuestLooks();
    cache.remove(normalized);
    await _persistMapCache(_guestLooksKey, cache);
  }

  @override
  bool isFavorite(String slug) {
    final normalized = slug.trim();
    if (normalized.isEmpty) return false;
    if (_authRepository.isAuthenticated) {
      return _cachedFavoriteSlugs.contains(normalized);
    }
    return _ensureGuestFavorites().containsKey(normalized);
  }

  @override
  List<String> get guestFavoriteSlugs => _ensureGuestFavorites().keys.toList();

  @override
  List<String> get guestLookSlugs => _ensureGuestLooks().keys.toList();

  @override
  Future<void> clearGuestLists() async {
    _guestFavorites = <String, Map<String, dynamic>>{};
    _guestLooks = <String, Map<String, dynamic>>{};
    await _sharedPreferences?.remove(_guestFavoritesKey);
    await _sharedPreferences?.remove(_guestLooksKey);
  }
}
