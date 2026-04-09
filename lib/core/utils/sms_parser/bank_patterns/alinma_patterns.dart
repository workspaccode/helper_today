class AlinmaPatterns {
  AlinmaPatterns._();

  // Arabic: تم سحب / تم إيداع
  static final debitAr = RegExp(
    r'تم سحب\s*([\d,]+\.?\d*)\s*SAR',
    unicode: true,
  );

  static final creditAr = RegExp(
    r'تم إيداع\s*([\d,]+\.?\d*)\s*SAR',
    unicode: true,
  );

  // English
  static final debitEn = RegExp(
    r'(?:withdrawn|debit(?:ed)?)\s*(?:SAR)?\s*([\d,]+\.?\d*)',
    caseSensitive: false,
  );

  static final creditEn = RegExp(
    r'(?:deposited|credit(?:ed)?)\s*(?:SAR)?\s*([\d,]+\.?\d*)',
    caseSensitive: false,
  );

  static final balance = RegExp(
    r'(?:[Bb]alance|رصيد):?\s*SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
    unicode: true,
  );

  static final reference = RegExp(
    r'(?:Ref|رقم\s*العملية)[:#\s]*([A-Z0-9\-]+)',
    caseSensitive: false,
    unicode: true,
  );

  static List<RegExp> get allAmountPatterns =>
      [debitAr, creditAr, debitEn, creditEn];
}
