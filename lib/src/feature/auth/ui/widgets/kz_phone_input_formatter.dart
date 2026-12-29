import 'package:flutter/services.dart';

/// Formats 10 local Kazakhstan/Russia phone digits as `### ### ## ##`.
///
/// If the user pastes an 11-digit number beginning with `7` or `8` (including
/// `+7 ...`), the leading country digit is stripped automatically.
class KzPhoneInputFormatter extends TextInputFormatter {
  const KzPhoneInputFormatter();

  static const int maxDigits = 10;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final oldDigits = _extractDigits(oldValue.text);
    final rawDigits = _extractDigits(newValue.text);
    final cursorOffset = newValue.selection.end.clamp(0, newValue.text.length);
    var digitsBeforeCursor = _extractDigits(newValue.text.substring(0, cursorOffset)).length;

    final selectedOldDigits = _selectedDigitCount(oldValue);
    final insertedDigits = rawDigits.length - (oldDigits.length - selectedOldDigits);
    final isPasteOrAutofill = insertedDigits > 1 || newValue.text.contains('+');

    if (rawDigits.length > maxDigits && !isPasteOrAutofill) {
      return oldValue;
    }

    var normalized = rawDigits;
    if (normalized.length > maxDigits &&
        isPasteOrAutofill &&
        (normalized.startsWith('7') || normalized.startsWith('8'))) {
      normalized = normalized.substring(1);
      if (digitsBeforeCursor > 0) {
        digitsBeforeCursor -= 1;
      }
    }

    if (normalized.length > maxDigits) {
      normalized = normalized.substring(0, maxDigits);
    }

    final formatted = formatDigits(normalized);
    final clampedDigitCursor = digitsBeforeCursor.clamp(0, normalized.length);
    final formattedCursor = _offsetForDigitIndex(formatted, clampedDigitCursor);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formattedCursor),
    );
  }

  static int _selectedDigitCount(TextEditingValue value) {
    final selection = value.selection;
    if (!selection.isValid || selection.isCollapsed) return 0;
    final start = selection.start.clamp(0, value.text.length);
    final end = selection.end.clamp(0, value.text.length);
    if (start >= end) return 0;
    return _extractDigits(value.text.substring(start, end)).length;
  }

  static String formatDigits(String digits) {
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i == 3 || i == 6 || i == 8) {
        buffer.write(' ');
      }
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  static String _extractDigits(String text) => text.replaceAll(RegExp(r'\D'), '');

  static int _offsetForDigitIndex(String formatted, int digitCount) {
    if (digitCount <= 0) return 0;
    var seen = 0;
    for (var i = 0; i < formatted.length; i++) {
      if (formatted[i] != ' ') {
        seen += 1;
        if (seen == digitCount) return i + 1;
      }
    }
    return formatted.length;
  }
}
