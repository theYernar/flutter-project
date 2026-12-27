import 'package:freezed_annotation/freezed_annotation.dart';

part 'club_dto.freezed.dart';
part 'club_dto.g.dart';

@freezed
sealed class ClubDTO with _$ClubDTO {
  const factory ClubDTO({
    num? balance,
    num? purchases,
    String? currency,
    ClubLevelDTO? level,
    ClubLevelDTO? nextLevel,
    num? remaining,
    num? progress,
    List<ClubLevelDTO>? levels,
    num? expiringBonuses,
    String? expiringDate,
  }) = _ClubDTO;

  factory ClubDTO.fromJson(Map<String, dynamic> json) => _$ClubDTOFromJson(json);
}

@freezed
sealed class ClubLevelDTO with _$ClubLevelDTO {
  const factory ClubLevelDTO({
    String? name,
    num? minTotal,
    num? cashbackPercent,
    List<String>? perks,
  }) = _ClubLevelDTO;

  factory ClubLevelDTO.fromJson(Map<String, dynamic> json) => _$ClubLevelDTOFromJson(json);
}

@freezed
sealed class PaginatedClubHistoryDTO with _$PaginatedClubHistoryDTO {
  const factory PaginatedClubHistoryDTO({
    int? currentPage,
    int? lastPage,
    int? perPage,
    int? total,
    String? nextPageUrl,
    List<ClubHistoryItemDTO>? data,
  }) = _PaginatedClubHistoryDTO;

  factory PaginatedClubHistoryDTO.fromJson(Map<String, dynamic> json) =>
      _$PaginatedClubHistoryDTOFromJson(json);
}

@freezed
sealed class ClubHistoryItemDTO with _$ClubHistoryItemDTO {
  const factory ClubHistoryItemDTO({int? id, String? title, num? amount, String? createdAt}) =
      _ClubHistoryItemDTO;

  factory ClubHistoryItemDTO.fromJson(Map<String, dynamic> json) =>
      _$ClubHistoryItemDTOFromJson(json);
}
