import 'package:sartoria/src/feature/home/data/home_remote_ds.dart';

abstract interface class IHomeRepository {
  Future<Map<String, dynamic>> getHomeData({String category = 'women'});

  Future<Map<String, dynamic>> getSearchData({String category = 'women'});

  Future<List<Map<String, dynamic>>> searchProducts({
    required String query,
    String category = 'women',
  });

  Future<Map<String, dynamic>> getSaleData({String filter = 'all'});

  Future<Map<String, dynamic>> getPhotoshootDetail(String shootId);

  Future<Map<String, dynamic>> getVideoDetail(String videoId);

  Future<Map<String, dynamic>> getLookbookData({String tab = 'all'});
}

final class HomeRepositoryImpl implements IHomeRepository {
  const HomeRepositoryImpl({required this._remoteDS});

  final IHomeRemoteDS _remoteDS;

  @override
  Future<Map<String, dynamic>> getHomeData({String category = 'women'}) {
    return _remoteDS.getHomeData(category: category);
  }

  @override
  Future<Map<String, dynamic>> getSearchData({String category = 'women'}) {
    return _remoteDS.getSearchData(category: category);
  }

  @override
  Future<List<Map<String, dynamic>>> searchProducts({
    required String query,
    String category = 'women',
  }) {
    return _remoteDS.searchProducts(query: query, category: category);
  }

  @override
  Future<Map<String, dynamic>> getSaleData({String filter = 'all'}) {
    return _remoteDS.getSaleData(filter: filter);
  }

  @override
  Future<Map<String, dynamic>> getPhotoshootDetail(String shootId) {
    return _remoteDS.getPhotoshootDetail(shootId);
  }

  @override
  Future<Map<String, dynamic>> getVideoDetail(String videoId) {
    return _remoteDS.getVideoDetail(videoId);
  }

  @override
  Future<Map<String, dynamic>> getLookbookData({String tab = 'all'}) {
    return _remoteDS.getLookbookData(tab: tab);
  }
}
