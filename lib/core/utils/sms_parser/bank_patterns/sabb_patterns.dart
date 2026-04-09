class SabbPatterns {
  SabbPatterns._();

  static final debitEn = RegExp(
    r'[Dd]ebit(?:ed)?.*?SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
  );

  static final creditEn = RegExp(
    r'[Cc]redit(?:ed)?.*?SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
  );

  static final debitAr = RegExp(
    r'(?:تم خصم|خصم مبلغ)\s*([\d,]+\.?\d*)\s*SAR',
    unicode: true,
  );

  static final creditAr = RegExp(
    r'(?:تم إيداع|إيداع مبلغ)\s*([\d,]+\.?\d*)\s*SAR',
    unicode: true,
  );

  static final balance = RegExp(
    r'(?:[Bb]al(?:ance)?|رصيد):?\s*SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
    unicode: true,
  );

  static final reference = RegExp(
    r'(?:Ref(?:erence)?|مرجع)[:#\s]*([A-Z0-9\-]+)',
    caseSensitive: false,
    unicode: true,
  );

  static List<RegExp> get allAmountPatterns =>
      [debitEn, creditEn, debitAr, creditAr];
}
