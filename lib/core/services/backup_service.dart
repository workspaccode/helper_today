import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' show Value;
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/tables/recurring_commitments_table.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class BackupService {
  BackupService(this._db, this._prefs);

  final AppDatabase _db;
  final SharedPreferences _prefs;

  static const _lastBackupKey = 'last_backup_date';
  static const _autoBackupKey = 'auto_backup_enabled';
  static const _backupFileName = 'helper_today_backup.htb';
  static const _magic = [0x48, 0x54, 0x42, 0x01]; // HTB\x01

  DateTime? get lastBackupDate {
    final ts = _prefs.getString(_lastBackupKey);
    return ts != null ? DateTime.tryParse(ts) : null;
  }

  bool get autoBackupEnabled => _prefs.getBool(_autoBackupKey) ?? false;

  Future<void> setAutoBackup(bool enabled) =>
      _prefs.setBool(_autoBackupKey, enabled);

  Future<File> exportBackup(String password) async {
    final json = await _buildBackupJson();
    final encrypted = _encrypt(utf8.encode(json), password);

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$_backupFileName');
    await file.writeAsBytes(encrypted);
    await _prefs.setString(_lastBackupKey, DateTime.now().toIso8601String());
    return file;
  }

  Future<void> importBackup(File file, String password) async {
    final bytes = await file.readAsBytes();
    final plainBytes = _decrypt(bytes, password);
    final json = utf8.decode(plainBytes);
    await _restoreFromJson(json);
    await _prefs.setString(_lastBackupKey, DateTime.now().toIso8601String());
  }

  Future<void> runAutoBackupIfNeeded(String password) async {
    if (!autoBackupEnabled) return;
    final last = lastBackupDate;
    if (last == null || DateTime.now().difference(last).inDays >= 7) {
      await exportBackup(password);
    }
  }

  // ── Serialization ────────────────────────────────────────────────────────

  Future<String> _buildBackupJson() async {
    final orders = await _db.ordersDao.watchAll().first;
    final invoices = await _db.invoicesDao.watchAll().first;
    final smsRecords = await _db.smsDao.watchAll().first;
    final categories = await _db.categoriesDao.getAll();
    final plans = await _db.plansDao.getAll();
    final commitments = await _db.recurringCommitmentsDao.getAll();
    final transfers = await _db.familyTransfersDao.getAll();
    final goals = await _db.savingsGoalsDao.getAll();

    return jsonEncode({
      'version': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'orders': orders.map(_orderToJson).toList(),
      'invoices': invoices.map(_invoiceToJson).toList(),
      'smsRecords': smsRecords.map(_smsToJson).toList(),
      'categories': categories.map(_categoryToJson).toList(),
      'plans': plans.map(_planToJson).toList(),
      'recurringCommitments': commitments.map(_commitmentToJson).toList(),
      'familyTransfers': transfers.map(_transferToJson).toList(),
      'savingsGoals': goals.map(_goalToJson).toList(),
    });
  }

  Future<void> _restoreFromJson(String jsonStr) async {
    final data = jsonDecode(jsonStr) as Map<String, dynamic>;
    final version = data['version'] as int? ?? 1;
    if (version > 1) throw Exception('نسخة ملف غير مدعومة: $version');

    await _db.transaction(() async {
      // Clear existing data in dependency order
      await _db.delete(_db.savingsGoalsTable).go();
      await _db.delete(_db.familyTransfersTable).go();
      await _db.delete(_db.recurringCommitmentsTable).go();
      await _db.delete(_db.invoicesTable).go();
      await _db.delete(_db.smsRecordsTable).go();
      await _db.delete(_db.ordersTable).go();
      await _db.delete(_db.userPlansTable).go();
      await _db.delete(_db.categoriesTable).go();

      for (final row in (data['categories'] as List)) {
        await _db.into(_db.categoriesTable)
            .insert(_categoryFromJson(row as Map<String, dynamic>));
      }
      for (final row in (data['plans'] as List)) {
        await _db.into(_db.userPlansTable)
            .insert(_planFromJson(row as Map<String, dynamic>));
      }
      for (final row in (data['orders'] as List)) {
        await _db.into(_db.ordersTable)
            .insert(_orderFromJson(row as Map<String, dynamic>));
      }
      for (final row in (data['invoices'] as List)) {
        await _db.into(_db.invoicesTable)
            .insert(_invoiceFromJson(row as Map<String, dynamic>));
      }
      for (final row in (data['smsRecords'] as List)) {
        await _db.into(_db.smsRecordsTable)
            .insert(_smsFromJson(row as Map<String, dynamic>));
      }
      for (final row in (data['recurringCommitments'] as List)) {
        await _db.into(_db.recurringCommitmentsTable)
            .insert(_commitmentFromJson(row as Map<String, dynamic>));
      }
      for (final row in (data['familyTransfers'] as List)) {
        await _db.into(_db.familyTransfersTable)
            .insert(_transferFromJson(row as Map<String, dynamic>));
      }
      for (final row in (data['savingsGoals'] as List)) {
        await _db.into(_db.savingsGoalsTable)
            .insert(_goalFromJson(row as Map<String, dynamic>));
      }
    });
  }

  // ── Row → JSON ────────────────────────────────────────────────────────────

  Map<String, dynamic> _orderToJson(OrderRow r) => {
        'id': r.id,
        'title': r.title,
        'amount': r.amount,
        'currency': r.currency,
        'dueDate': r.dueDate.toIso8601String(),
        'status': r.status,
        'categoryId': r.categoryId,
        'smsId': r.smsId,
        'planType': r.planType,
        'notes': r.notes,
        'createdAt': r.createdAt.toIso8601String(),
        'updatedAt': r.updatedAt.toIso8601String(),
      };

  Map<String, dynamic> _invoiceToJson(InvoiceRow r) => {
        'id': r.id,
        'orderId': r.orderId,
        'pdfPath': r.pdfPath,
        'createdAt': r.createdAt.toIso8601String(),
        'smsProof': r.smsProof,
        'totalAmount': r.totalAmount,
        'currency': r.currency,
        'invoiceNumber': r.invoiceNumber,
      };

  Map<String, dynamic> _smsToJson(SmsRecordRow r) => {
        'id': r.id,
        'sender': r.sender,
        'body': r.body,
        'amount': r.amount,
        'receivedAt': r.receivedAt.toIso8601String(),
        'bankName': r.bankName,
        'isLinked': r.isLinked,
        'currency': r.currency,
        'referenceNumber': r.referenceNumber,
        'rawHash': r.rawHash,
        'parseStatus': r.parseStatus,
        'matchedOrderId': r.matchedOrderId,
      };

  Map<String, dynamic> _categoryToJson(CategoryRow r) => {
        'id': r.id,
        'name': r.name,
        'icon': r.icon,
        'color': r.color,
        'monthlyLimit': r.monthlyLimit,
        'isDefault': r.isDefault,
        'planType': r.planType,
      };

  Map<String, dynamic> _planToJson(UserPlanRow r) => {
        'id': r.id,
        'planType': r.planType,
        'monthlyBudget': r.monthlyBudget,
        'currency': r.currency,
        'startDate': r.startDate.toIso8601String(),
        'isActive': r.isActive,
      };

  Map<String, dynamic> _commitmentToJson(RecurringCommitmentRow r) => {
        'id': r.id,
        'title': r.title,
        'amount': r.amount,
        'currency': r.currency,
        'recurrenceType': r.recurrenceType.index,
        'startDate': r.startDate.toIso8601String(),
        'nextDueDate': r.nextDueDate.toIso8601String(),
        'status': r.status,
        'categoryId': r.categoryId,
        'notes': r.notes,
        'notifyBefore': r.notifyBefore,
        'notifyDaysBefore': r.notifyDaysBefore,
        'createdAt': r.createdAt.toIso8601String(),
        'updatedAt': r.updatedAt.toIso8601String(),
      };

  Map<String, dynamic> _transferToJson(FamilyTransferRow r) => {
        'id': r.id,
        'recipientName': r.recipientName,
        'relationship': r.relationship,
        'amount': r.amount,
        'currency': r.currency,
        'amountInBaseCurrency': r.amountInBaseCurrency,
        'transferDate': r.transferDate.toIso8601String(),
        'notes': r.notes,
        'status': r.status,
        'smsProofId': r.smsProofId,
        'createdAt': r.createdAt.toIso8601String(),
        'updatedAt': r.updatedAt.toIso8601String(),
      };

  Map<String, dynamic> _goalToJson(SavingsGoalRow r) => {
        'id': r.id,
        'title': r.title,
        'description': r.description,
        'targetAmount': r.targetAmount,
        'currentAmount': r.currentAmount,
        'currency': r.currency,
        'targetDate': r.targetDate?.toIso8601String(),
        'categoryId': r.categoryId,
        'status': r.status,
        'notifyOnProgress': r.notifyOnProgress,
      };

  // ── JSON → Companion ──────────────────────────────────────────────────────

  OrdersTableCompanion _orderFromJson(Map<String, dynamic> j) =>
      OrdersTableCompanion.insert(
        title: j['title'] as String,
        amount: j['amount'] as double,
        dueDate: DateTime.parse(j['dueDate'] as String),
        currency: Value(j['currency'] as String? ?? 'SAR'),
        status: Value(j['status'] as String? ?? 'pending'),
        planType: Value(j['planType'] as String? ?? 'normal'),
        categoryId: Value(j['categoryId'] as int?),
        smsId: Value(j['smsId'] as int?),
        notes: Value(j['notes'] as String?),
        createdAt: Value(DateTime.parse(j['createdAt'] as String)),
        updatedAt: Value(DateTime.parse(j['updatedAt'] as String)),
      );

  InvoicesTableCompanion _invoiceFromJson(Map<String, dynamic> j) =>
      InvoicesTableCompanion.insert(
        orderId: j['orderId'] as int,
        totalAmount: j['totalAmount'] as double,
        invoiceNumber: j['invoiceNumber'] as String,
        pdfPath: Value(j['pdfPath'] as String?),
        smsProof: Value(j['smsProof'] as String?),
        currency: Value(j['currency'] as String? ?? 'SAR'),
        createdAt: Value(DateTime.parse(j['createdAt'] as String)),
      );

  SmsRecordsTableCompanion _smsFromJson(Map<String, dynamic> j) =>
      SmsRecordsTableCompanion.insert(
        sender: j['sender'] as String,
        body: j['body'] as String,
        receivedAt: DateTime.parse(j['receivedAt'] as String),
        amount: Value(j['amount'] as double?),
        bankName: Value(j['bankName'] as String?),
        isLinked: Value(j['isLinked'] as bool? ?? false),
        currency: Value(j['currency'] as String? ?? 'SAR'),
        referenceNumber: Value(j['referenceNumber'] as String?),
        rawHash: j['rawHash'] as String? ?? '',
        parseStatus: Value(j['parseStatus'] as String? ?? 'unknown'),
        matchedOrderId: Value(j['matchedOrderId'] as int?),
      );

  CategoriesTableCompanion _categoryFromJson(Map<String, dynamic> j) =>
      CategoriesTableCompanion.insert(
        name: j['name'] as String,
        icon: Value(j['icon'] as String? ?? 'folder'),
        color: Value(j['color'] as int? ?? 0xFF9E9E9E),
        planType: Value(j['planType'] as String? ?? 'normal'),
        monthlyLimit: Value(j['monthlyLimit'] as double?),
        isDefault: Value(j['isDefault'] as bool? ?? false),
      );

  UserPlansTableCompanion _planFromJson(Map<String, dynamic> j) =>
      UserPlansTableCompanion.insert(
        planType: j['planType'] as String,
        startDate: DateTime.parse(j['startDate'] as String),
        monthlyBudget: Value(j['monthlyBudget'] as double? ?? 0),
        currency: Value(j['currency'] as String? ?? 'SAR'),
        isActive: Value(j['isActive'] as bool? ?? false),
      );

  RecurringCommitmentsTableCompanion _commitmentFromJson(
          Map<String, dynamic> j) =>
      RecurringCommitmentsTableCompanion.insert(
        title: j['title'] as String,
        amount: j['amount'] as double,
        recurrenceType: RecurrenceType.values[j['recurrenceType'] as int],
        startDate: DateTime.parse(j['startDate'] as String),
        currency: Value(j['currency'] as String? ?? 'SAR'),
        nextDueDate: DateTime.parse(j['nextDueDate'] as String),
        status: Value(j['status'] as String? ?? 'active'),
        categoryId: Value(j['categoryId'] as int?),
        notes: Value(j['notes'] as String?),
        notifyBefore: Value(j['notifyBefore'] as bool? ?? true),
        notifyDaysBefore: Value(j['notifyDaysBefore'] as int? ?? 3),
        createdAt: Value(DateTime.parse(j['createdAt'] as String)),
        updatedAt: Value(DateTime.parse(j['updatedAt'] as String)),
      );

  FamilyTransfersTableCompanion _transferFromJson(Map<String, dynamic> j) =>
      FamilyTransfersTableCompanion.insert(
        recipientName: j['recipientName'] as String,
        amount: j['amount'] as double,
        transferDate: DateTime.parse(j['transferDate'] as String),
        relationship: Value(j['relationship'] as String? ?? ''),
        currency: Value(j['currency'] as String? ?? 'SAR'),
        status: Value(j['status'] as String? ?? 'completed'),
        amountInBaseCurrency: Value(j['amountInBaseCurrency'] as double?),
        notes: Value(j['notes'] as String?),
        smsProofId: Value(j['smsProofId'] as int?),
        createdAt: Value(DateTime.parse(j['createdAt'] as String)),
        updatedAt: Value(DateTime.parse(j['updatedAt'] as String)),
      );

  SavingsGoalsTableCompanion _goalFromJson(Map<String, dynamic> j) =>
      SavingsGoalsTableCompanion.insert(
        title: j['title'] as String,
        targetAmount: j['targetAmount'] as double,
        currentAmount: Value(j['currentAmount'] as double? ?? 0),
        currency: Value(j['currency'] as String? ?? 'SAR'),
        status: Value(j['status'] as String? ?? 'active'),
        description: Value(j['description'] as String?),
        targetDate: Value(j['targetDate'] != null
            ? DateTime.parse(j['targetDate'] as String)
            : null),
        categoryId: Value(j['categoryId'] as int?),
        notifyOnProgress: Value(j['notifyOnProgress'] as bool? ?? true),
      );

  // ── Encryption (PBKDF2 + CTR-XOR) ────────────────────────────────────────

  Uint8List _encrypt(List<int> plaintext, String password) {
    final salt = _randomBytes(16);
    final key = _deriveKey(password, salt);
    final keystream = _generateKeystream(key, plaintext.length);

    final encrypted = Uint8List(plaintext.length);
    for (var i = 0; i < plaintext.length; i++) {
      encrypted[i] = plaintext[i] ^ keystream[i];
    }

    // Format: MAGIC(4) + SALT(16) + LEN(4) + ENCRYPTED_DATA
    final result = BytesBuilder();
    result.add(_magic);
    result.add(salt);
    result.add(_int32ToBytes(plaintext.length));
    result.add(encrypted);
    return result.toBytes();
  }

  Uint8List _decrypt(Uint8List data, String password) {
    // Validate magic bytes
    for (var i = 0; i < 4; i++) {
      if (data[i] != _magic[i]) throw Exception('ملف نسخة احتياطية غير صالح');
    }

    final salt = data.sublist(4, 20);
    final length = _int32FromBytes(data.sublist(20, 24));
    final encrypted = data.sublist(24, 24 + length);

    final key = _deriveKey(password, salt);
    final keystream = _generateKeystream(key, length);

    final plaintext = Uint8List(length);
    for (var i = 0; i < length; i++) {
      plaintext[i] = encrypted[i] ^ keystream[i];
    }
    return plaintext;
  }

  /// PBKDF2 with HMAC-SHA256, 10000 iterations, 32-byte output
  Uint8List _deriveKey(String password, List<int> salt,
      {int iterations = 10000}) {
    final pwBytes = utf8.encode(password);
    final blockIndex = Uint8List(4)..[3] = 1;
    var u = Uint8List.fromList(
        Hmac(sha256, pwBytes).convert([...salt, ...blockIndex]).bytes);
    final t = Uint8List.fromList(u);
    for (var i = 1; i < iterations; i++) {
      u = Uint8List.fromList(Hmac(sha256, pwBytes).convert(u).bytes);
      for (var j = 0; j < 32; j++) {
        t[j] ^= u[j];
      }
    }
    return t;
  }

  /// CTR keystream: SHA256(key || counter) for each 32-byte block
  Uint8List _generateKeystream(Uint8List key, int length) {
    final stream = BytesBuilder();
    var counter = 0;
    while (stream.length < length) {
      final block = sha256
          .convert([...key, ...(_int32ToBytes(counter))])
          .bytes;
      stream.add(block);
      counter++;
    }
    return Uint8List.fromList(stream.toBytes().sublist(0, length));
  }

  Uint8List _randomBytes(int count) {
    final rng = Random.secure();
    return Uint8List.fromList(
        List.generate(count, (_) => rng.nextInt(256)));
  }

  Uint8List _int32ToBytes(int value) => Uint8List(4)
    ..[0] = (value >> 24) & 0xff
    ..[1] = (value >> 16) & 0xff
    ..[2] = (value >> 8) & 0xff
    ..[3] = value & 0xff;

  int _int32FromBytes(List<int> bytes) =>
      (bytes[0] << 24) | (bytes[1] << 16) | (bytes[2] << 8) | bytes[3];
}
