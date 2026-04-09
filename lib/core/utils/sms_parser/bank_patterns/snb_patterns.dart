class SnbPatterns {
  SnbPatterns._();

  // English: Amount: SAR 500.00 Merchant: NAME
  static final debitMerchant = RegExp(
    r'Amount:\s*SAR\s*([\d,]+\.?\d*).*?Merchant:\s*(.+?)(?:\s*Bal|$)',
    caseSensitive: false,
    dotAll: true,
  );

  // English: Transfer Amount: SAR
  static final debitTransfer = RegExp(
    r'[Tt]ransfer.*?Amount:\s*SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
  );

  // Arabic: تم خصم مبلغ
  static final debitAr = RegExp(
    r'(?:تم خصم|خصم) مبلغ\s*([\d,]+\.?\d*)\s*SAR',
    unicode: true,
  );

  // Credit: Credited with SAR
  static final creditEn = RegExp(
    r'[Cc]redited.*?SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
  );

  // Balance
  static final balance = RegExp(
    r'(?:[Bb]al(?:ance)?|رصيد):?\s*SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
    unicode: true,
  );

  // Reference
  static final reference = RegExp(
    r'(?:Ref(?:erence)?|رقم)[:#\s]*([A-Z0-9\-]+)',
    caseSensitive: false,
    unicode: true,
  );

  static List<RegExp> get allAmountPatterns => [
        debitMerchant,
        debitTransfer,
        debitAr,
        creditEn,
      ];
}
