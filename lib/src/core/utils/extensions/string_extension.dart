extension StringExtension on String {
  static const Duration _almatyUtcOffset = Duration(hours: 5);

  static const List<String> _ruMonthsGenitive = [
    'января',
    'февраля',
    'марта',
    'апреля',
    'мая',
    'июня',
    'июля',
    'августа',
    'сентября',
    'октября',
    'ноября',
    'декабря',
  ];

  String limit(int length) => length < this.length ? substring(0, length) : this;

  /// Formats `+77777777777` or `77777777777` -> `+7 777 777 77 77`.
  String formatAsPhone() {
    final digits = replaceAll(RegExp(r'\D'), '');
    if (digits.length == 11 && (digits.startsWith('7') || digits.startsWith('8'))) {
      final local = digits.substring(1);
      return '+7 ${local.substring(0, 3)} ${local.substring(3, 6)} ${local.substring(6, 8)} ${local.substring(8, 10)}';
    }
    if (length == 12 && startsWith('+')) {
      return '${substring(0, 2)} ${substring(2, 5)} ${substring(5, 8)} ${substring(8, 10)} ${substring(10, 12)}';
    }
    return this;
  }

  /// Strips non-digits and normalizes Kazakhstan numbers to `+7XXXXXXXXXX`.
  String toApiPhone() {
    final digits = replaceAll(RegExp(r'\D'), '');
    if (digits.length == 10) return '+7$digits';
    if (digits.length == 11 && digits.startsWith('8')) return '+7${digits.substring(1)}';
    if (digits.length == 11 && digits.startsWith('7')) return '+$digits';
    return trim();
  }

  /// Parses a UTC ISO-8601 timestamp and formats date in Almaty time (UTC+5),
  /// e.g. `2026-05-12T10:40:00Z` -> `12 мая`.
  String formatAsAlmatyDate() {
    final parsed = DateTime.tryParse(trim());
    if (parsed == null) return this;
    final almaty = parsed.toUtc().add(_almatyUtcOffset);
    return '${almaty.day} ${_ruMonthsGenitive[almaty.month - 1]}';
  }

  /// Parses a UTC ISO-8601 timestamp and formats date & time in Almaty time (UTC+5),
  /// e.g. `2026-05-12T10:40:00Z` -> `12 мая, 15:40`.
  String formatAsAlmatyDateTime() {
    final parsed = DateTime.tryParse(trim());
    if (parsed == null) return this;
    final almaty = parsed.toUtc().add(_almatyUtcOffset);
    final hh = almaty.hour.toString().padLeft(2, '0');
    final mm = almaty.minute.toString().padLeft(2, '0');
    return '${almaty.day} ${_ruMonthsGenitive[almaty.month - 1]}, $hh:$mm';
  }

  /// Converts `DD.MM.YYYY` -> `YYYY-MM-DD` for API `birth_date`.
  String? toIsoBirthDate() {
    final parts = trim().split('.');
    if (parts.length != 3) return null;
    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final year = int.tryParse(parts[2]);
    if (day == null || month == null || year == null) return null;
    if (year < 1900 || month < 1 || month > 12 || day < 1 || day > 31) return null;
    final y = year.toString().padLeft(4, '0');
    final m = month.toString().padLeft(2, '0');
    final d = day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Converts API `YYYY-MM-DD` -> `DD.MM.YYYY` for display in forms.
  String fromIsoBirthDate() {
    final trimmed = trim();
    final datePart = trimmed.contains('T') ? trimmed.split('T').first : trimmed;
    final parts = datePart.split('-');
    if (parts.length != 3) return trimmed;
    return '${parts[2]}.${parts[1]}.${parts[0]}';
  }
}
