class SmsNormalizer {
  SmsNormalizer._();

  static String normalize(String text) {
    var result = text;
    result = _normalizeArabicDigits(result);
    result = _normalizeCurrencyTerms(result);
    result = _collapseWhitespace(result);
    return result;
  }

  /// Convert Arabic-Indic digits (٠١٢٣٤٥٦٧٨٩) to ASCII (0123456789)
  static String _normalizeArabicDigits(String text) {
    const arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    var result = text;
    for (var i = 0; i < arabicDigits.length; i++) {
      result = result.replaceAll(arabicDigits[i], '$i');
    }
    return result;
  }

  /// Normalize currency synonyms to standard forms
  static String _normalizeCurrencyTerms(String text) {
    return text
        .replaceAll('ريال سعودي', 'SAR')
        .replaceAll('ريالا سعوديا', 'SAR')
        .replaceAll('ريالاً سعودياً', 'SAR')
        .replaceAll('ر.س.', 'SAR')
        .replaceAll('ر.س', 'SAR')
        .replaceAll('ريال', 'SAR')
        .replaceAll('SR ', 'SAR ');
  }

  /// Collapse multiple whitespace characters to single space
  static String _collapseWhitespace(String text) {
    return text.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  /// Parse amount string (removes commas, handles Arabic decimal separator)
  static double? parseAmount(String raw) {
    final cleaned = raw
        .replaceAll(',', '')
        .replaceAll('٬', '')
        .trim();
    return double.tryParse(cleaned);
  }
}
