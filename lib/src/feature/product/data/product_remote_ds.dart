import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';

abstract interface class IProductRemoteDS {
  Future<ProductDTO> getProductBySlug(String slug);

  Future<PaginatedProductsDTO> getRelatedProducts({String? category, int page = 1});

  Future<List<InfoPageDTO>> getPages();

  Future<InfoPageDTO> getPageBySlug(String slug);
}

final class ProductRemoteDSImpl implements IProductRemoteDS {
  const ProductRemoteDSImpl({required this._restClient});

  final IRestClient _restClient;

  @override
  Future<ProductDTO> getProductBySlug(String slug) async {
    final response = await _restClient.get('/api/v1/products/$slug');
    return ProductDTO.fromJson(response);
  }

  @override
  Future<PaginatedProductsDTO> getRelatedProducts({String? category, int page = 1}) async {
    final response = await _restClient.get(
      '/api/v1/products',
      queryParams: {
        'page': page,
        if (category != null && category.isNotEmpty) 'category': category,
      },
      returnFullData: true,
    );
    return PaginatedProductsDTO.fromJson(response);
  }

  @override
  Future<List<InfoPageDTO>> getPages() async {
    final response = await _restClient.get('/api/v1/pages');
    final list = response['data'] as List<dynamic>? ?? const [];
    return list.whereType<Map<String, dynamic>>().map(InfoPageDTO.fromJson).toList();
  }

  @override
  Future<InfoPageDTO> getPageBySlug(String slug) async {
    final response = await _restClient.get('/api/v1/pages/$slug');
    return InfoPageDTO.fromJson(response);
  }
}
