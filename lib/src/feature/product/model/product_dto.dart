import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/feature/catalog/model/catalog_dto.dart';

part 'product_dto.freezed.dart';
part 'product_dto.g.dart';

@freezed
sealed class ProductMediaDTO with _$ProductMediaDTO {
  const factory ProductMediaDTO({String? type, String? url, String? thumbnailUrl}) =
      _ProductMediaDTO;

  factory ProductMediaDTO.fromJson(Map<String, dynamic> json) => _$ProductMediaDTOFromJson(json);
}

@freezed
sealed class ProductVariantDTO with _$ProductVariantDTO {
  const factory ProductVariantDTO({int? id, String? size, String? color, bool? available}) =
      _ProductVariantDTO;

  factory ProductVariantDTO.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantDTOFromJson(json);
}

@freezed
sealed class ProductDTO with _$ProductDTO {
  const factory ProductDTO({
    int? id,
    String? name,
    String? slug,
    String? sku,
    num? price,
    num? salePrice,
    String? currency,
    CategoryDTO? category,
    List<AudienceDTO>? audiences,
    List<ProductMediaDTO>? media,
    String? description,
    String? composition,
    String? care,
    List<ProductVariantDTO>? variants,
  }) = _ProductDTO;

  factory ProductDTO.fromJson(Map<String, dynamic> json) => _$ProductDTOFromJson(json);
}

@freezed
sealed class PaginatedProductsDTO with _$PaginatedProductsDTO {
  const factory PaginatedProductsDTO({
    int? currentPage,
    List<ProductDTO>? data,
    int? lastPage,
    int? perPage,
    int? total,
    String? nextPageUrl,
  }) = _PaginatedProductsDTO;

  factory PaginatedProductsDTO.fromJson(Map<String, dynamic> json) =>
      _$PaginatedProductsDTOFromJson(json);
}

@freezed
sealed class InfoPageDTO with _$InfoPageDTO {
  const factory InfoPageDTO({String? title, String? slug, String? body}) = _InfoPageDTO;

  factory InfoPageDTO.fromJson(Map<String, dynamic> json) => _$InfoPageDTOFromJson(json);
}

@freezed
sealed class ProductReviewDTO with _$ProductReviewDTO {
  const factory ProductReviewDTO({
    int? id,
    String? author,
    int? rating,
    String? fit,
    String? body,
    String? photoUrl,
    String? createdAt,
  }) = _ProductReviewDTO;

  factory ProductReviewDTO.fromJson(Map<String, dynamic> json) => _$ProductReviewDTOFromJson(json);
}

@freezed
sealed class ProductReviewsResponseDTO with _$ProductReviewsResponseDTO {
  const factory ProductReviewsResponseDTO({
    num? rating,
    List<ProductReviewDTO>? data,
    int? currentPage,
    int? lastPage,
    int? perPage,
    int? total,
  }) = _ProductReviewsResponseDTO;

  factory ProductReviewsResponseDTO.fromJson(Map<String, dynamic> json) =>
      _$ProductReviewsResponseDTOFromJson(json);
}
