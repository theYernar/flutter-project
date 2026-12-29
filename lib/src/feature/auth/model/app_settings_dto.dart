import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings_dto.freezed.dart';
part 'app_settings_dto.g.dart';

@freezed
sealed class AppSettingsDTO with _$AppSettingsDTO {
  const factory AppSettingsDTO({
    AppSignInSettingsDTO? signIn,
    String? contactPhone,
    String? contactEmail,
    String? boutiqueAddress,
    String? whatsappUrl,
    String? telegramUrl,
    int? returnDays,
    List<AppOptionDTO>? returnReasons,
    List<AppOptionDTO>? returnHandovers,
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

extension AppSettingsDTOX on AppSettingsDTO {
  bool get hasContactPhone => contactPhone != null && contactPhone!.trim().isNotEmpty;

  bool get hasBoutiqueAddress => boutiqueAddress != null && boutiqueAddress!.trim().isNotEmpty;

  bool get hasWhatsapp => whatsappUrl != null && whatsappUrl!.trim().isNotEmpty;

  bool get hasTelegram => telegramUrl != null && telegramUrl!.trim().isNotEmpty;

  bool get hasStylistContacts => hasWhatsapp || hasTelegram;

  bool get hasAnyContact => hasStylistContacts || hasContactPhone;

  String? pageSlug(String key) {
    final map = pages;
    if (map == null || map.isEmpty) return null;
    final raw = map[key];
    if (raw is String && raw.trim().isNotEmpty) return raw.trim();
    if (raw is Map<String, dynamic>) {
      final slug = raw['slug'] as String?;
      if (slug != null && slug.trim().isNotEmpty) return slug.trim();
    }
    return null;
  }
}
