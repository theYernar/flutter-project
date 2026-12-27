import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings_dto.freezed.dart';
part 'app_settings_dto.g.dart';

@freezed
sealed class AppSettingsDTO with _$AppSettingsDTO {
  const factory AppSettingsDTO({
    AppSignInSettingsDTO? signIn,
    String? contactPhone,
    String? contactEmail,
    int? returnDays,
    List<AppOptionDTO>? returnReasons,
    List<AppOptionDTO>? returnHandoverMethods,
    List<AppOptionDTO>? handoverMethods,
    List<AppOptionDTO>? reviewFits,
    Map<String, dynamic>? pages,
  }) = _AppSettingsDTO;

  factory AppSettingsDTO.fromJson(Map<String, dynamic> json) => _$AppSettingsDTOFromJson(json);
}

@freezed
sealed class AppSignInSettingsDTO with _$AppSignInSettingsDTO {
  const factory AppSignInSettingsDTO({bool? sms, bool? password}) = _AppSignInSettingsDTO;

  factory AppSignInSettingsDTO.fromJson(Map<String, dynamic> json) =>
      _$AppSignInSettingsDTOFromJson(json);
}

@freezed
sealed class AppOptionDTO with _$AppOptionDTO {
  const factory AppOptionDTO({
    String? value,
    String? key,
    String? code,
    String? label,
    String? title,
    String? hint,
  }) = _AppOptionDTO;

  factory AppOptionDTO.fromJson(Map<String, dynamic> json) => _$AppOptionDTOFromJson(json);
}
