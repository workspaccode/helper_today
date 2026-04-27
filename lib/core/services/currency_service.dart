import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class CurrencyService {
  CurrencyService(this._prefs);

  final SharedPreferences _prefs;

  static const _ratesKey = 'currency_rates';
  static const _lastFetchKey = 'currency_rates_fetched_at';
  static const _baseCurrency = 'SAR';
  static const _supportedCurrencies = ['SAR', 'EGP', 'USD', 'EUR', 'GBP'];

  // Returns exchange rate: 1 SAR = X targetCurrency
  double getRate(String targetCurrency) {
    if (targetCurrency == _baseCurrency) return 1.0;
    final rates = _cachedRates();
    return rates[targetCurrency] ?? _fallbackRate(targetCurrency);
  }

  // Convert amount from one currency to another
  double convert(double amount, String from, String to) {
    if (from == to) return amount;
    final fromRate = getRate(from);  // 1 SAR = fromRate [from]
    final toRate = getRate(to);      // 1 SAR = toRate [to]
    // amount [from] → amount/fromRate SAR → amount/fromRate * toRate [to]
    if (fromRate == 0) return 0;
    return (amount / fromRate) * toRate;
  }

  // Format for display: "1 SAR = X EGP"
  String rateLabel(String from, String to) {
    final rate = convert(1.0, from, to);
    return '1 $from = ${rate.toStringAsFixed(2)} $to';
  }

  bool get hasCachedRates => _cachedRates().isNotEmpty;

  DateTime? get lastUpdated {
    final ts = _prefs.getString(_lastFetchKey);
    return ts != null ? DateTime.tryParse(ts) : null;
  }

  bool get needsRefresh {
    final last = lastUpdated;
    if (last == null) return true;
    return DateTime.now().difference(last).inHours >= 24;
  }

  Future<bool> fetchRates() async {
    try {
      final uri = Uri.parse(
        'https://api.frankfurter.app/latest?from=$_baseCurrency&to=${_supportedCurrencies.where((c) => c != _baseCurrency).join(",")}',
      );
      final response = await http.get(uri).timeout(const Duration(seconds: 10));
      if (response.statusCode != 200) return false;

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final rates = (data['rates'] as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, (v as num).toDouble()));

      await _prefs.setString(_ratesKey, jsonEncode(rates));
      await _prefs.setString(
          _lastFetchKey, DateTime.now().toIso8601String());
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> fetchIfNeeded() async {
    if (needsRefresh) await fetchRates();
  }

  Map<String, double> _cachedRates() {
    final raw = _prefs.getString(_ratesKey);
    if (raw == null) return {};
    try {
      return (jsonDecode(raw) as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, (v as num).toDouble()));
    } catch (_) {
      return {};
    }
  }

  // Hardcoded fallback rates (approximate, as of early 2026)
  double _fallbackRate(String currency) => switch (currency) {
        'EGP' => 16.2,
        'USD' => 0.267,
        'EUR' => 0.245,
        'GBP' => 0.208,
        _ => 1.0,
      };
}
