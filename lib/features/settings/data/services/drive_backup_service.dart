import 'dart:io';

import 'package:googleapis/drive/v3.dart' as drive;
import 'package:helper_today/features/settings/data/services/google_auth_service.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class DriveBackupService {
  static const _backupFileName = 'helper_today_backup.sqlite';
  static const _backupFolderName = 'HelperToday';

  static Future<drive.DriveApi?> _getApi() async {
    final headers = await GoogleAuthService.getAuthHeaders();
    if (headers == null) return null;
    final client = _AuthClient(headers);
    return drive.DriveApi(client);
  }

  static Future<String?> _getOrCreateFolder(drive.DriveApi api) async {
    final existing = await api.files.list(
      q: "name='$_backupFolderName' and mimeType='application/vnd.google-apps.folder' and trashed=false",
      spaces: 'drive',
      $fields: 'files(id)',
    );
    if (existing.files != null && existing.files!.isNotEmpty) {
      return existing.files!.first.id;
    }
    final folder = await api.files.create(
      drive.File()
        ..name = _backupFolderName
        ..mimeType = 'application/vnd.google-apps.folder',
    );
    return folder.id;
  }

  static Future<void> backup() async {
    final api = await _getApi();
    if (api == null) throw Exception('غير مسجل الدخول بـ Google');

    final dir = await getApplicationDocumentsDirectory();
    final dbFile = File('${dir.path}/helper_today.sqlite');
    if (!dbFile.existsSync()) throw Exception('قاعدة البيانات غير موجودة');

    final folderId = await _getOrCreateFolder(api);
    final bytes = await dbFile.readAsBytes();

    // Check if backup already exists → update, else create
    final existing = await api.files.list(
      q: "name='$_backupFileName' and '$folderId' in parents and trashed=false",
      spaces: 'drive',
      $fields: 'files(id)',
    );

    final media = drive.Media(
      Stream.fromIterable([bytes]),
      bytes.length,
      contentType: 'application/octet-stream',
    );

    if (existing.files != null && existing.files!.isNotEmpty) {
      await api.files.update(
        drive.File()..name = _backupFileName,
        existing.files!.first.id!,
        uploadMedia: media,
      );
    } else {
      await api.files.create(
        drive.File()
          ..name = _backupFileName
          ..parents = [folderId!],
        uploadMedia: media,
      );
    }
  }

  static Future<void> restore() async {
    final api = await _getApi();
    if (api == null) throw Exception('غير مسجل الدخول بـ Google');

    final folderId = await _getOrCreateFolder(api);
    final files = await api.files.list(
      q: "name='$_backupFileName' and '$folderId' in parents and trashed=false",
      spaces: 'drive',
      $fields: 'files(id)',
    );

    if (files.files == null || files.files!.isEmpty) {
      throw Exception('لا يوجد باك أب محفوظ');
    }

    final media = await api.files.get(
      files.files!.first.id!,
      downloadOptions: drive.DownloadOptions.fullMedia,
    ) as drive.Media;

    final dir = await getApplicationDocumentsDirectory();
    final dbFile = File('${dir.path}/helper_today.sqlite');
    final bytes = <int>[];
    await media.stream.forEach(bytes.addAll);
    await dbFile.writeAsBytes(bytes);
  }
}

class _AuthClient extends http.BaseClient {
  _AuthClient(this._headers);
  final Map<String, String> _headers;
  final _inner = http.Client();

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers.addAll(_headers);
    return _inner.send(request);
  }
}
