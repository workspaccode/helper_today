class BankConstants {
  BankConstants._();

  /// Map of bank name → list of known SMS sender IDs
  static const Map<String, List<String>> senderIds = {
    'AlRajhi': [
      'ALRAJHI',
      'AlRajhiBank',
      'RAJHI',
      'AlRajhi',
      'ARB',
    ],
    'SNB': [
      'SNB',
      'SNBAlAhli',
      'NCBE',
      'ALAHLIBANK',
      'BankAlAhli',
    ],
    'BSF': [
      'BSF',
      'BSFBANK',
      'Banque Saudi Fransi',
      'SaudiFransi',
    ],
    'Alinma': [
      'ALINMA',
      'AlinmaBank',
      'ALINMABANK',
      'Alinma',
    ],
    'SABB': [
      'SABB',
      'SABBBank',
      'HSBC',
      'HSBCSA',
    ],
    'Riyad': [
      'RIYADBANK',
      'RiyadBank',
      'RIYAD',
    ],
    'ANB': [
      'ANB',
      'ArabNational',
      'ARABNATBANK',
    ],
    'SIB': [
      'SIB',
      'SaudiInvest',
    ],
  };

  /// Identify bank name from SMS sender address
  static String? identifyBank(String sender) {
    final senderUpper = sender.toUpperCase();
    for (final entry in senderIds.entries) {
      for (final id in entry.value) {
        if (senderUpper.contains(id.toUpperCase())) {
          return entry.key;
        }
      }
    }
    return null;
  }

  static bool isBankSender(String sender) => identifyBank(sender) != null;
}
