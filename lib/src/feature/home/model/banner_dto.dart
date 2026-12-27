import 'package:freezed_annotation/freezed_annotation.dart';

part 'banner_dto.freezed.dart';
part 'banner_dto.g.dart';

@freezed
sealed class BannerDTO with _$BannerDTO {
  const factory BannerDTO({
    int? id,
    String? eyebrow,
    String? title,
    String? description,
    String? imageUrl,
  }) = _BannerDTO;

  factory BannerDTO.fromJson(Map<String, dynamic> json) => _$BannerDTOFromJson(json);
}
