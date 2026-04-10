import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DataClearService {
  final AppDatabase _database;
  final SharedPreferences _prefs;

  DataClearService(this._database, this._prefs);

  Future<void> clearAllData() async {
    await clearDatabase();
    await clearSharedPreferences();
    await clearCache();
    await clearAppFiles();
  }

  Future<void> clearDatabase() async {
    try {
      await _database.customStatement('DELETE FROM orders_table');
      await _database.customStatement('DELETE FROM invoices_table');
      await _database.customStatement('DELETE FROM sms_records_table');
      await _database.customStatement('DELETE FROM categories_table');
      await _database.customStatement('DELETE FROM user_plans_table');
      if (kDebugMode) {
        debugPrint('Database cleared successfully');
      }
    } catch (e) {
      debugPrint('Error clearing database: $e');
      rethrow;
    }
  }

  Future<void> clearSharedPreferences() async {
    try {
      await _prefs.clear();
      if (kDebugMode) {
        debugPrint('SharedPreferences cleared successfully');
      }
    } catch (e) {
      debugPrint('Error clearing SharedPreferences: $e');
      rethrow;
    }
  }

  Future<void> clearCache() async {
    try {
      final cacheDir = await getTemporaryDirectory();
      await _deleteDirectoryContents(cacheDir);
      if (kDebugMode) {
        debugPrint('Cache cleared successfully');
      }
    } catch (e) {
      debugPrint('Error clearing cache: $e');
      rethrow;
    }
  }

  Future<void> clearAppFiles() async {
    try {
      final appDir = await getApplicationDocumentsDirectory();
      final files = appDir.listSync();
      for (final file in files) {
        if (file is File) {
          await file.delete();
        } else if (file is Directory) {
          await _deleteDirectory(file);
        }
      }
      if (kDebugMode) {
        debugPrint('App files cleared successfully');
      }
    } catch (e) {
      debugPrint('Error clearing app files: $e');
      rethrow;
    }
  }

  Future<void> _deleteDirectoryContents(Directory dir) async {
    final files = dir.listSync();
    for (final file in files) {
      if (file is File) {
        await file.delete();
      } else if (file is Directory) {
        await _deleteDirectory(file);
      }
    }
  }

  Future<void> _deleteDirectory(Directory dir) async {
    await dir.delete(recursive: true);
  }

  Future<Map<String, dynamic>> getStorageStats() async {
    final cacheDir = await getTemporaryDirectory();
    final appDir = await getApplicationDocumentsDirectory();

    return {
      'cacheSize': await _getDirectorySize(cacheDir),
      'appDataSize': await _getDirectorySize(appDir),
      'databaseSize': await _getDatabaseSize(),
    };
  }

  Future<int> _getDirectorySize(Directory dir) async {
    int size = 0;
    try {
      final files = dir.listSync(recursive: true);
      for (final file in files) {
        if (file is File) {
          size += await file.length();
        }
      }
    } catch (e) {
      debugPrint('Error calculating directory size: $e');
    }
    return size;
  }

  Future<int> _getDatabaseSize() async {
    try {
      final appDir = await getApplicationDocumentsDirectory();
      final dbFile = File('${appDir.path}/helper_today.sqlite');
      if (await dbFile.exists()) {
        return await dbFile.length();
      }
    } catch (e) {
      debugPrint('Error getting database size: $e');
    }
    return 0;
  }
}
