import 'package:sartoria/src/core/utils/refined_logger.dart';
import 'package:sartoria/src/feature/product/data/product_dto_mapper.dart';
import 'package:sartoria/src/feature/product/data/product_remote_ds.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';

abstract interface class IProductRepository {
  Future<ProductDTO> getProductBySlug(String slug);

  Future<List<InfoPageDTO>> getPages();

  Future<InfoPageDTO> getPageBySlug(String slug);

  Future<Map<String, dynamic>> getProductDetail({
    required String productId,
    Map<String, dynamic>? initialProduct,
  });
}

final class ProductRepositoryImpl implements IProductRepository {
  const ProductRepositoryImpl({required this._remoteDS});

  final IProductRemoteDS _remoteDS;

  @override
  Future<ProductDTO> getProductBySlug(String slug) => _remoteDS.getProductBySlug(slug);

  @override
  Future<List<InfoPageDTO>> getPages() => _remoteDS.getPages();

  @override
  Future<InfoPageDTO> getPageBySlug(String slug) => _remoteDS.getPageBySlug(slug);

  @override
  Future<Map<String, dynamic>> getProductDetail({
    required String productId,
    Map<String, dynamic>? initialProduct,
  }) async {
    final slug = (initialProduct?['slug'] as String?)?.isNotEmpty == true
        ? initialProduct!['slug'] as String
        : productId;

    final product = await _remoteDS.getProductBySlug(slug);

    List<ProductDTO> related = const [];
    InfoPageDTO? deliveryPage;

    await Future.wait([
      _fetchRelatedProductsSafely().then((items) => related = items),
      _fetchDeliveryPageSafely().then((page) => deliveryPage = page),
    ]);

    return productDetailMapFromDto(product, wearWith: related, deliveryPage: deliveryPage);
  }

  Future<List<ProductDTO>> _fetchRelatedProductsSafely() async {
    try {
      final paginated = await _remoteDS.getRelatedProducts();
      return paginated.data ?? const [];
    } on Object catch (error, stackTrace) {
      logger.warn('Failed to fetch related products', error: error, stackTrace: stackTrace);
      return const [];
    }
  }

  Future<InfoPageDTO?> _fetchDeliveryPageSafely() async {
    try {
      return await _remoteDS.getPageBySlug('demo-delivery');
    } on Object catch (error, stackTrace) {
      logger.warn('Failed to fetch delivery info page', error: error, stackTrace: stackTrace);
      return null;
    }
  }
}
