import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/feature/product/data/product_mock_data.dart';

abstract interface class IProductRemoteDS {
  Future<Map<String, dynamic>> getProductDetail({
    required String productId,
    Map<String, dynamic>? initialProduct,
  });
}

final class ProductRemoteDSImpl implements IProductRemoteDS {
  const ProductRemoteDSImpl({required this._restClient});

  // ignore: unused_field
  final IRestClient _restClient;

  @override
  Future<Map<String, dynamic>> getProductDetail({
    required String productId,
    Map<String, dynamic>? initialProduct,
  }) async {
    // TODO: Replace mock response with `_restClient.get('/api/products/$productId')`.
    final merged = Map<String, dynamic>.from(productDetailDefaultMock);
    merged['id'] = productId;

    if (initialProduct != null) {
      final title = initialProduct['title'] as String?;
      if (title != null && title.isNotEmpty) {
        merged['title'] = title;
        merged['short_title'] = title;
      }

      final price = (initialProduct['sale_price'] ?? initialProduct['price']) as num?;
      if (price != null) {
        merged['price'] = price;
      }

      final currency = initialProduct['currency'] as String?;
      if (currency != null && currency.isNotEmpty) {
        merged['currency'] = currency;
      }

      final imageUrl = initialProduct['image_url'] as String?;
      if (imageUrl != null && imageUrl.isNotEmpty) {
        final defaultImages = (productDetailDefaultMock['images'] as List<dynamic>)
            .map((e) => '$e')
            .where((url) => url != imageUrl)
            .toList();
        merged['images'] = [imageUrl, ...defaultImages];
      }
    }

    return merged;
  }
}
