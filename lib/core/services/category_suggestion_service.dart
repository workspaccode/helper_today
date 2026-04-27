import 'package:helper_today/database/daos/categories_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class CategorySuggestionService {
  CategorySuggestionService(this._categoriesDao, this._prefs);

  final CategoriesDao _categoriesDao;
  final SharedPreferences _prefs;

  // Key: "suggestion_{keyword}" → category name
  static const _historyPrefix = 'cat_hist_';

  // Merchant → category name patterns (Arabic + English)
  static const _merchantPatterns = <String, String>{
    // Food & Beverages
    'starbucks': 'مستلزمات',
    'dunkin': 'مستلزمات',
    'mcdonalds': 'مستلزمات',
    'kfc': 'مستلزمات',
    'pizza': 'مستلزمات',
    'burger': 'مستلزمات',
    'مطعم': 'مستلزمات',
    'كافيه': 'مستلزمات',
    'بيتزا': 'مستلزمات',

    // Groceries
    'carrefour': 'مستلزمات',
    'lulu': 'مستلزمات',
    'panda': 'مستلزمات',
    'danube': 'مستلزمات',
    'hypermarket': 'مستلزمات',
    'supermarket': 'مستلزمات',
    'بقاله': 'مستلزمات',
    'جرير': 'مستلزمات',

    // Transportation
    'uber': 'مواصلات',
    'careem': 'مواصلات',
    'taxi': 'مواصلات',
    'fuel': 'مواصلات',
    'gas': 'مواصلات',
    'محطة': 'مواصلات',
    'بنزين': 'مواصلات',

    // Housing
    'rent': 'سكن',
    'ايجار': 'سكن',
    'إيجار': 'سكن',
    'عقار': 'سكن',

    // Bills & Utilities
    'stc': 'فواتير',
    'zain': 'فواتير',
    'mobily': 'فواتير',
    'electricity': 'فواتير',
    'water': 'فواتير',
    'internet': 'فواتير',
    'كهرباء': 'فواتير',
    'ماء': 'فواتير',
    'اتصالات': 'فواتير',
    'فاتوره': 'فواتير',
    'فاتورة': 'فواتير',

    // Health
    'pharmacy': 'مستلزمات',
    'hospital': 'مستلزمات',
    'clinic': 'مستلزمات',
    'صيدلية': 'مستلزمات',
    'مستشفى': 'مستلزمات',
    'عيادة': 'مستلزمات',
  };

  /// Suggest category based on order title + SMS sender.
  /// Returns category ID or null if no suggestion.
  Future<int?> suggest(String title, {String? smsSender}) async {
    final categories = await _categoriesDao.getAll();
    if (categories.isEmpty) return null;

    final titleLower = title.toLowerCase();
    final senderLower = (smsSender ?? '').toLowerCase();
    final searchText = '$titleLower $senderLower';

    // 1. Check user history first (highest priority)
    final historyName = _lookupHistory(titleLower);
    if (historyName != null) {
      final match = categories.firstWhere(
        (c) => c.name == historyName,
        orElse: () => categories.first,
      );
      return match.id;
    }

    // 2. Match against merchant patterns
    for (final entry in _merchantPatterns.entries) {
      if (searchText.contains(entry.key)) {
        final match = categories.firstWhere(
          (c) => c.name == entry.value,
          orElse: () => categories.first,
        );
        return match.id;
      }
    }

    return null;
  }

  /// Record user's manual category selection for learning.
  Future<void> recordSelection(String orderTitle, String categoryName) async {
    final words = orderTitle
        .toLowerCase()
        .split(RegExp(r'[\s،,]+'))
        .where((w) => w.length > 2)
        .take(3);
    for (final word in words) {
      await _prefs.setString('$_historyPrefix$word', categoryName);
    }
  }

  String? _lookupHistory(String title) {
    final words = title.split(RegExp(r'[\s،,]+')).where((w) => w.length > 2);
    for (final word in words) {
      final saved = _prefs.getString('$_historyPrefix$word');
      if (saved != null) return saved;
    }
    return null;
  }
}
