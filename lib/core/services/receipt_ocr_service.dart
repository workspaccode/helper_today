import 'dart:io';

import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:injectable/injectable.dart';

class OcrResult {
  const OcrResult({
    required this.rawText,
    this.amount,
    this.date,
    this.merchantName,
  });

  final String rawText;
  final double? amount;
  final DateTime? date;
  final String? merchantName;

  bool get hasAmount => amount != null;
}

@lazySingleton
class ReceiptOcrService {
  final _recognizer = TextRecognizer(script: TextRecognitionScript.latin);

  Future<OcrResult> scanImage(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    final recognized = await _recognizer.processImage(inputImage);
    final text = recognized.text;

    return OcrResult(
      rawText: text,
      amount: _extractAmount(text),
      date: _extractDate(text),
      merchantName: _extractMerchant(text),
    );
  }

  void dispose() => _recognizer.close();

  // ── Extraction helpers ────────────────────────────────────────────────────

  double? _extractAmount(String text) {
    // Patterns: "SAR 250.00", "ريال 250", "250.00 SAR", "المبلغ: 250"
    final patterns = [
      RegExp(r'(?:SAR|ر\.س|ريال)\s*(\d{1,6}(?:[.,]\d{1,2})?)',
          caseSensitive: false),
      RegExp(r'(\d{1,6}(?:[.,]\d{1,2})?)\s*(?:SAR|ر\.س|ريال)',
          caseSensitive: false),
      RegExp(r'(?:total|المبلغ|الإجمالي|المجموع)[^\d]*(\d{1,6}(?:[.,]\d{1,2})?)',
          caseSensitive: false),
      RegExp(r'(\d{1,3}(?:,\d{3})*(?:\.\d{1,2})?)'),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(text);
      if (match != null) {
        final raw = match.group(1)!.replaceAll(',', '');
        final value = double.tryParse(raw);
        if (value != null && value > 0 && value < 1000000) return value;
      }
    }
    return null;
  }

  DateTime? _extractDate(String text) {
    // Patterns: dd/MM/yyyy, dd-MM-yyyy, yyyy-MM-dd
    final patterns = [
      RegExp(r'(\d{2})[/\-\.](\d{2})[/\-\.](\d{4})'),
      RegExp(r'(\d{4})[/\-\.](\d{2})[/\-\.](\d{2})'),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(text);
      if (match != null) {
        try {
          final g1 = int.parse(match.group(1)!);
          final g2 = int.parse(match.group(2)!);
          final g3 = int.parse(match.group(3)!);
          if (g1 > 31) {
            // yyyy-MM-dd
            return DateTime(g1, g2, g3);
          } else {
            // dd/MM/yyyy
            return DateTime(g3, g2, g1);
          }
        } catch (_) {
          continue;
        }
      }
    }
    return null;
  }

  String? _extractMerchant(String text) {
    // Take the first non-empty line that doesn't look like a number/date
    final lines = text
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.length > 3 && !RegExp(r'^\d').hasMatch(l))
        .toList();

    if (lines.isEmpty) return null;
    // Prefer lines with Arabic characters or known patterns
    final arabic = lines.firstWhere(
      (l) => RegExp(r'[؀-ۿ]').hasMatch(l) && l.length < 50,
      orElse: () => lines.first,
    );
    return arabic.length > 50 ? arabic.substring(0, 50) : arabic;
  }
}
