import 'package:sartoria/src/core/utils/extensions/string_extension.dart';
import 'package:sartoria/src/core/utils/refined_logger.dart';
import 'package:sartoria/src/feature/auth/data/auth_repository.dart';
import 'package:sartoria/src/feature/auth/model/app_settings_dto.dart';
import 'package:sartoria/src/feature/product/data/product_dto_mapper.dart';
import 'package:sartoria/src/feature/product/data/product_remote_ds.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';

abstract interface class IProductRepository {
  Future<ProductDTO> getProductBySlug(String slug);

  Future<ProductReviewsResponseDTO> getProductReviews(String slug, {int page = 1});

  Future<List<InfoPageDTO>> getPages();

  Future<InfoPageDTO> getPageBySlug(String slug);

  Future<Map<String, dynamic>> getProductDetail({
    required String productId,
    Map<String, dynamic>? initialProduct,
  });
}

final class ProductRepositoryImpl implements IProductRepository {
  const ProductRepositoryImpl({required this._remoteDS, this._authRepository});

  final IProductRemoteDS _remoteDS;
  final IAuthRepository? _authRepository;

  @override
  Future<ProductDTO> getProductBySlug(String slug) => _remoteDS.getProductBySlug(slug);

  @override
  Future<ProductReviewsResponseDTO> getProductReviews(String slug, {int page = 1}) =>
      _remoteDS.getProductReviews(slug, page: page);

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
    ProductReviewsResponseDTO reviews = const ProductReviewsResponseDTO();

    await Future.wait([
      _fetchRelatedProductsSafely(slug).then((items) => related = items),
      _fetchDeliveryPageSafely().then((page) => deliveryPage = page),
      _fetchReviewsSafely(slug).then((response) => reviews = response),
    ]);

    final detail = productDetailMapFromDto(product, wearWith: related, deliveryPage: deliveryPage);
    final reviewItems = (reviews.data ?? const <ProductReviewDTO>[])
        .map(
          (r) => <String, dynamic>{
            'id': r.id,
            'author': r.author ?? '',
            'rating': r.rating ?? 0,
            'fit': r.fit ?? '',
            'body': r.body ?? '',
            'photo_url': r.photoUrl ?? '',
            'date': r.createdAt?.formatAsAlmatyDate() ?? '',
          },
        )
        .toList();

    return {
      ...detail,
      'reviews_rating': reviews.rating,
      'reviews_count': reviews.total ?? reviewItems.length,
      'reviews': reviewItems,
    };
  }

  Future<List<ProductDTO>> _fetchRelatedProductsSafely(String slug) async {
    try {
      final related = await _remoteDS.getRelatedProductsBySlug(slug);
      if (related.isNotEmpty) return related;
      final paginated = await _remoteDS.getRelatedProducts();
      return paginated.data ?? const [];
    } on Object catch (error, stackTrace) {
      logger.warn('Failed to fetch related products', error: error, stackTrace: stackTrace);
      return const [];
    }
  }

  Future<ProductReviewsResponseDTO> _fetchReviewsSafely(String slug) async {
    try {
      return await _remoteDS.getProductReviews(slug);
    } on Object catch (error, stackTrace) {
      logger.warn('Failed to fetch product reviews', error: error, stackTrace: stackTrace);
      return const ProductReviewsResponseDTO();
    }
  }

  Future<InfoPageDTO?> _fetchDeliveryPageSafely() async {
    try {
      final slug = _authRepository?.cachedSettings?.pageSlug('delivery') ?? 'demo-delivery';
      return await _remoteDS.getPageBySlug(slug);
    } on Object catch (error, stackTrace) {
      logger.warn('Failed to fetch delivery info page', error: error, stackTrace: stackTrace);
      return null;
    }
  }
}
