import 'package:flutter/services.dart';

/// Formats up to 8 numeric digits as `DD.MM.YYYY`.
class DdMmYyyyInputFormatter extends TextInputFormatter {
  const DdMmYyyyInputFormatter();

  static const int maxDigits = 8;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final rawDigits = _extractDigits(newValue.text);
    final cursorOffset = newValue.selection.end.clamp(0, newValue.text.length);
    final digitsBeforeCursor = _extractDigits(newValue.text.substring(0, cursorOffset)).length;

    final clamped = rawDigits.length > maxDigits ? rawDigits.substring(0, maxDigits) : rawDigits;
    final formatted = formatDigits(clamped);
    final targetDigitIndex = digitsBeforeCursor.clamp(0, clamped.length);
    final nextCursor = _offsetForDigitIndex(formatted, targetDigitIndex);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: nextCursor),
    );
  }

  static String formatDigits(String digits) {
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) {
        buffer.write('.');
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
      if (formatted[i] != '.') {
        seen += 1;
        if (seen == digitCount) return i + 1;
      }
    }
    return formatted.length;
  }
}
