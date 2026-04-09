class BsfPatterns {
  BsfPatterns._();

  static final debitEn = RegExp(
    r'[Dd]ebit.*?SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
  );

  static final debitAr = RegExp(
    r'(?:سحب|خصم).*?([\d,]+\.?\d*)\s*SAR',
    unicode: true,
  );

  static final creditEn = RegExp(
    r'[Cc]redit.*?SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
  );

  static final creditAr = RegExp(
    r'(?:إيداع|دائن).*?([\d,]+\.?\d*)\s*SAR',
    unicode: true,
  );

  static final balance = RegExp(
    r'(?:[Bb]alance|رصيد):?\s*SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
    unicode: true,
  );

  static final reference = RegExp(
    r'(?:Ref|رقم)[:#\s]*([A-Z0-9\-]+)',
    caseSensitive: false,
    unicode: true,
  );

  static List<RegExp> get allAmountPatterns =>
      [debitEn, debitAr, creditEn, creditAr];
}
