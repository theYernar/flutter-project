import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_dto.freezed.dart';
part 'catalog_dto.g.dart';

@freezed
sealed class AudienceDTO with _$AudienceDTO {
  const factory AudienceDTO({int? id, String? name, String? slug}) = _AudienceDTO;

  factory AudienceDTO.fromJson(Map<String, dynamic> json) => _$AudienceDTOFromJson(json);
}

@freezed
sealed class CategoryDTO with _$CategoryDTO {
  const factory CategoryDTO({
    int? id,
    int? parentId,
    String? name,
    String? slug,
    String? description,
    int? active,
  }) = _CategoryDTO;

  factory CategoryDTO.fromJson(Map<String, dynamic> json) => _$CategoryDTOFromJson(json);
}
