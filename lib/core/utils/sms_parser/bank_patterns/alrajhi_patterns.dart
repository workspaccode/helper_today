class AlRajhiPatterns {
  AlRajhiPatterns._();

  // Arabic: عملية شراء بمبلغ 500 SAR
  static final debitPurchaseAr = RegExp(
    r'عملية شراء.*?بمبلغ\s+([\d,]+\.?\d*)\s*SAR',
    unicode: true,
  );

  // Arabic: تحويل بمبلغ
  static final debitTransferAr = RegExp(
    r'(?:تحويل|حوالة).*?بمبلغ\s+([\d,]+\.?\d*)\s*SAR',
    unicode: true,
  );

  // Arabic: إيداع / استلام
  static final creditDepositAr = RegExp(
    r'(?:إيداع|استلمت|وردك)\s+([\d,]+\.?\d*)\s*SAR',
    unicode: true,
  );

  // English: Purchase of SAR 500.00
  static final debitPurchaseEn = RegExp(
    r'[Pp]urchase.*?SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
  );

  // English: Transfer of SAR 500
  static final debitTransferEn = RegExp(
    r'[Tt]ransfer.*?SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
  );

  // Balance: رصيدك / Balance
  static final balanceAr = RegExp(
    r'(?:رصيدك|الرصيد)\s*([\d,]+\.?\d*)\s*SAR',
    unicode: true,
  );

  static final balanceEn = RegExp(
    r'[Bb]alance:?\s*SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
  );

  // Reference number
  static final reference = RegExp(
    r'(?:رقم العملية|رقم المرجع|Ref(?:erence)?\.?)[:#\s]*([A-Z0-9\-]+)',
    unicode: true,
    caseSensitive: false,
  );

  // Generic amount (fallback)
  static final amountGeneric = RegExp(
    r'([\d,]+\.?\d*)\s*SAR',
    caseSensitive: false,
  );

  static List<RegExp> get debitPatterns => [
        debitPurchaseAr,
        debitTransferAr,
        debitPurchaseEn,
        debitTransferEn,
      ];

  static List<RegExp> get creditPatterns => [creditDepositAr];

  static List<RegExp> get allAmountPatterns => [
        ...debitPatterns,
        ...creditPatterns,
        amountGeneric,
      ];
}
