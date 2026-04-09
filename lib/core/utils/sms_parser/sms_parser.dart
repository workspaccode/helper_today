import 'dart:convert';
import 'package:crypto/crypto.dart' show md5;
import 'package:helper_today/core/constants/bank_constants.dart';
import 'package:helper_today/core/utils/sms_parser/bank_patterns/alrajhi_patterns.dart';
import 'package:helper_today/core/utils/sms_parser/bank_patterns/alinma_patterns.dart';
import 'package:helper_today/core/utils/sms_parser/bank_patterns/bsf_patterns.dart';
import 'package:helper_today/core/utils/sms_parser/bank_patterns/sabb_patterns.dart';
import 'package:helper_today/core/utils/sms_parser/bank_patterns/snb_patterns.dart';
import 'package:helper_today/core/utils/sms_parser/models/parsed_sms.dart';
import 'package:helper_today/core/utils/sms_parser/sms_normalizer.dart';

class SmsParser {
  SmsParser._();

  // Generic fallback patterns
  static final _amountBeforeSar = RegExp(
    r'([\d,]+\.?\d*)\s*SAR',
    caseSensitive: false,
  );
  static final _sarBeforeAmount = RegExp(
    r'SAR\s*([\d,]+\.?\d*)',
    caseSensitive: false,
  );
  static final _referenceGeneric = RegExp(
    r'(?:ref(?:erence)?|مرجع|المرجع|رقم العملية)[:#\s]*([A-Z0-9\-]+)',
    unicode: true,
    caseSensitive: false,
  );

  /// Parse an incoming SMS message into a structured [ParsedSms]
  static ParsedSms parse({
    required String sender,
    required String body,
    required DateTime receivedAt,
  }) {
    final bankName = BankConstants.identifyBank(sender);
    final normalized = SmsNormalizer.normalize(body);

    double? amount;
    String? referenceNumber;
    double? balance;
    double confidence = 0.0;
    ParseStatus status = ParseStatus.failed;

    if (bankName != null) {
      final result = _parseBankSpecific(bankName, normalized);
      amount = result.$1;
      referenceNumber = result.$2;
      balance = result.$3;
    }

    // Fallback generic patterns
    amount ??= _extractAmountGeneric(normalized);
    referenceNumber ??= _referenceGeneric
        .firstMatch(normalized)
        ?.group(1);

    if (amount != null) {
      confidence = bankName != null ? 0.85 : 0.5;
      if (referenceNumber != null) confidence += 0.1;
      status = confidence >= 0.75
          ? ParseStatus.success
          : ParseStatus.partial;
    }

    return ParsedSms(
      sender: sender,
      body: body,
      receivedAt: receivedAt,
      bankName: bankName,
      amount: amount,
      currency: 'SAR',
      referenceNumber: referenceNumber,
      balance: balance,
      parseStatus: status,
      confidence: confidence.clamp(0.0, 1.0),
      rawHash: _computeHash(sender, body, receivedAt),
    );
  }

  static (double?, String?, double?) _parseBankSpecific(
      String bankName, String normalized) {
    double? amount;
    String? reference;
    double? balance;

    switch (bankName) {
      case 'AlRajhi':
        for (final pattern in AlRajhiPatterns.allAmountPatterns) {
          final match = pattern.firstMatch(normalized);
          if (match != null) {
            amount = SmsNormalizer.parseAmount(match.group(1) ?? '');
            if (amount != null) break;
          }
        }
        final refMatch = AlRajhiPatterns.reference.firstMatch(normalized);
        reference = refMatch?.group(1);
        final balMatch = AlRajhiPatterns.balanceAr.firstMatch(normalized) ??
            AlRajhiPatterns.balanceEn.firstMatch(normalized);
        balance = balMatch != null
            ? SmsNormalizer.parseAmount(balMatch.group(1) ?? '')
            : null;

      case 'SNB':
        for (final pattern in SnbPatterns.allAmountPatterns) {
          final match = pattern.firstMatch(normalized);
          if (match != null) {
            amount = SmsNormalizer.parseAmount(match.group(1) ?? '');
            if (amount != null) break;
          }
        }
        reference = SnbPatterns.reference.firstMatch(normalized)?.group(1);
        final balMatch = SnbPatterns.balance.firstMatch(normalized);
        balance = balMatch != null
            ? SmsNormalizer.parseAmount(balMatch.group(1) ?? '')
            : null;

      case 'BSF':
        for (final pattern in BsfPatterns.allAmountPatterns) {
          final match = pattern.firstMatch(normalized);
          if (match != null) {
            amount = SmsNormalizer.parseAmount(match.group(1) ?? '');
            if (amount != null) break;
          }
        }
        reference = BsfPatterns.reference.firstMatch(normalized)?.group(1);

      case 'Alinma':
        for (final pattern in AlinmaPatterns.allAmountPatterns) {
          final match = pattern.firstMatch(normalized);
          if (match != null) {
            amount = SmsNormalizer.parseAmount(match.group(1) ?? '');
            if (amount != null) break;
          }
        }
        reference = AlinmaPatterns.reference.firstMatch(normalized)?.group(1);

      case 'SABB':
        for (final pattern in SabbPatterns.allAmountPatterns) {
          final match = pattern.firstMatch(normalized);
          if (match != null) {
            amount = SmsNormalizer.parseAmount(match.group(1) ?? '');
            if (amount != null) break;
          }
        }
        reference = SabbPatterns.reference.firstMatch(normalized)?.group(1);
    }

    return (amount, reference, balance);
  }

  static double? _extractAmountGeneric(String normalized) {
    for (final pattern in [_sarBeforeAmount, _amountBeforeSar]) {
      final match = pattern.firstMatch(normalized);
      if (match != null) {
        final amount = SmsNormalizer.parseAmount(match.group(1) ?? '');
        if (amount != null && amount > 0) return amount;
      }
    }
    return null;
  }

  static String _computeHash(
      String sender, String body, DateTime receivedAt) {
    final input = '$sender|$body|${receivedAt.millisecondsSinceEpoch}';
    return md5.convert(utf8.encode(input)).toString();
  }
}
