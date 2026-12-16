import 'package:sartoria/src/feature/product/data/product_remote_ds.dart';

abstract interface class IProductRepository {
  Future<Map<String, dynamic>> getProductDetail({
    required String productId,
    Map<String, dynamic>? initialProduct,
  });
}

final class ProductRepositoryImpl implements IProductRepository {
  const ProductRepositoryImpl({required this._remoteDS});

  final IProductRemoteDS _remoteDS;

  @override
  Future<Map<String, dynamic>> getProductDetail({
    required String productId,
    Map<String, dynamic>? initialProduct,
  }) {
    return _remoteDS.getProductDetail(productId: productId, initialProduct: initialProduct);
  }
}
