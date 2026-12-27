import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/catalog/model/catalog_dto.dart';
import 'package:sartoria/src/feature/home/model/banner_dto.dart';
import 'package:sartoria/src/feature/home/model/editorial_dto.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';

abstract interface class IHomeRemoteDS {
  Future<List<BannerDTO>> getBanners();

  Future<List<AudienceDTO>> getAudiences();

  Future<List<CategoryDTO>> getCategories();

  Future<PaginatedProductsDTO> getProducts({
    int page = 1,
    String? audience,
    String? category,
    String? query,
    bool? saleOnly,
    String? sort,
  });

  Future<PaginatedProductsDTO> getSaleProducts({String? discount, int page = 1});

  Future<PaginatedEditorialsDTO> getEditorials({int page = 1});

  Future<EditorialDTO> getEditorialBySlug(String slug);
}

final class HomeRemoteDSImpl implements IHomeRemoteDS {
  const HomeRemoteDSImpl({required this._restClient});

  final IRestClient _restClient;

  @override
  Future<List<BannerDTO>> getBanners() async {
    try {
      final response = await _restClient.get('/api/v1/banners');
      final list = response['data'] as List<dynamic>? ?? const [];
      return list.whereType<Map<String, dynamic>>().map(BannerDTO.fromJson).toList();
    } on Object catch (error) {
      if (isNotFoundError(error)) return const [];
      rethrow;
    }
  }

  @override
  Future<List<AudienceDTO>> getAudiences() async {
    final response = await _restClient.get('/api/v1/audiences');
    final list = response['data'] as List<dynamic>? ?? const [];
    return list.whereType<Map<String, dynamic>>().map(AudienceDTO.fromJson).toList();
  }

  @override
  Future<List<CategoryDTO>> getCategories() async {
    final response = await _restClient.get('/api/v1/categories');
    final list = response['data'] as List<dynamic>? ?? const [];
    return list.whereType<Map<String, dynamic>>().map(CategoryDTO.fromJson).toList();
  }

  @override
  Future<PaginatedProductsDTO> getProducts({
    int page = 1,
    String? audience,
    String? category,
    String? query,
    bool? saleOnly,
    String? sort,
  }) async {
    final queryParams = <String, Object?>{
      'page': page,
      if (audience != null && audience.isNotEmpty) 'audience': audience,
      if (category != null && category.isNotEmpty) 'category': category,
      if (query != null && query.isNotEmpty) 'q': query,
      if (saleOnly == true) 'sale': 1,
      if (sort != null && sort.isNotEmpty) 'sort': sort,
    };

    final response = await _restClient.get(
      '/api/v1/products',
      queryParams: queryParams,
      returnFullData: true,
    );
    return PaginatedProductsDTO.fromJson(response);
  }

  @override
  Future<PaginatedProductsDTO> getSaleProducts({String? discount, int page = 1}) async {
    final queryParams = <String, Object?>{
      'page': page,
      if (discount != null && discount.isNotEmpty) 'discount': discount,
    };

    final response = await _restClient.get(
      '/api/v1/sale',
      queryParams: queryParams,
      returnFullData: true,
    );
    return PaginatedProductsDTO.fromJson(response);
  }

  @override
  Future<PaginatedEditorialsDTO> getEditorials({int page = 1}) async {
    final response = await _restClient.get(
      '/api/v1/editorials',
      queryParams: {'page': page},
      returnFullData: true,
    );
    return PaginatedEditorialsDTO.fromJson(response);
  }

  @override
  Future<EditorialDTO> getEditorialBySlug(String slug) async {
    final response = await _restClient.get('/api/v1/editorials/$slug');
    return EditorialDTO.fromJson(response);
  }
}
