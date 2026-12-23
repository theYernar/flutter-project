import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';

part 'editorial_dto.freezed.dart';
part 'editorial_dto.g.dart';

@freezed
sealed class EditorialGalleryItemDTO with _$EditorialGalleryItemDTO {
  const factory EditorialGalleryItemDTO({String? url, String? thumbnailUrl}) =
      _EditorialGalleryItemDTO;

  factory EditorialGalleryItemDTO.fromJson(Map<String, dynamic> json) =>
      _$EditorialGalleryItemDTOFromJson(json);
}

@freezed
sealed class EditorialDTO with _$EditorialDTO {
  const factory EditorialDTO({
    String? title,
    String? slug,
    String? kind,
    String? excerpt,
    String? body,
    String? videoUrl,
    String? coverUrl,
    List<EditorialGalleryItemDTO>? gallery,
    List<ProductDTO>? products,
  }) = _EditorialDTO;

  factory EditorialDTO.fromJson(Map<String, dynamic> json) => _$EditorialDTOFromJson(json);
}

@freezed
sealed class PaginatedEditorialsDTO with _$PaginatedEditorialsDTO {
  const factory PaginatedEditorialsDTO({
    int? currentPage,
    List<EditorialDTO>? data,
    int? lastPage,
    int? perPage,
    int? total,
    String? nextPageUrl,
  }) = _PaginatedEditorialsDTO;

  factory PaginatedEditorialsDTO.fromJson(Map<String, dynamic> json) =>
      _$PaginatedEditorialsDTOFromJson(json);
}
