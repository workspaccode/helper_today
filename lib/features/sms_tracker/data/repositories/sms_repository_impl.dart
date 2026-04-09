import 'package:drift/drift.dart';
import 'package:helper_today/core/constants/bank_constants.dart';
import 'package:helper_today/core/platform/sms_inbox_service.dart';
import 'package:helper_today/database/daos/sms_dao.dart';
import 'package:helper_today/database/tables/sms_records_table.dart';
import 'package:helper_today/features/sms_tracker/domain/entities/sms_record_entity.dart';
import 'package:helper_today/features/sms_tracker/domain/repositories/sms_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SmsRepository)
class SmsRepositoryImpl implements SmsRepository {
  const SmsRepositoryImpl(this._dao, this._inboxService);
  final SmsDao _dao;
  final SmsInboxService _inboxService;

  @override
  Stream<List<SmsRecordEntity>> watchAll() =>
      _dao.watchAll().map((rows) => rows.map(_fromRow).toList());

  @override
  Stream<List<SmsRecordEntity>> watchUnlinked() =>
      _dao.watchUnlinked().map((rows) => rows.map(_fromRow).toList());

  @override
  Future<int> saveRecord(SmsRecordEntity record) => _dao.insertRecord(
        SmsRecordsTableCompanion.insert(
          sender: record.sender,
          body: record.body,
          amount: Value(record.amount),
          receivedAt: record.receivedAt,
          bankName: Value(record.bankName),
          isLinked: Value(record.isLinked),
          currency: Value(record.currency),
          referenceNumber: Value(record.referenceNumber),
          rawHash: record.rawHash,
          parseStatus: Value(record.parseStatus),
          matchedOrderId: Value(record.matchedOrderId),
        ),
      );

  @override
  Future<void> markLinked(int id, int orderId) =>
      _dao.markLinked(id, orderId);

  @override
  Future<SmsRecordEntity?> findByHash(String hash) async {
    final row = await _dao.findByHash(hash);
    return row != null ? _fromRow(row) : null;
  }

  @override
  Future<List<SmsRecordEntity>> syncInbox({int limit = 100}) async {
    final messages = await _inboxService.syncBankMessages(limit: limit);
    final saved = <SmsRecordEntity>[];
    for (final msg in messages) {
      final existing = await _dao.findByHash(msg.rawHash ?? '');
      if (existing != null) continue;

      final entity = SmsRecordEntity(
        id: 0,
        sender: msg.sender,
        body: msg.body,
        receivedAt: msg.receivedAt,
        rawHash: msg.rawHash ?? '',
        parseStatus: msg.parseStatus.name,
        amount: msg.amount,
        bankName: msg.bankName ?? BankConstants.identifyBank(msg.sender),
        currency: msg.currency,
        referenceNumber: msg.referenceNumber,
      );

      final id = await saveRecord(entity);
      saved.add(entity.copyWith(id: id));
    }
    return saved;
  }

  @override
  Future<void> delete(int id) => _dao.deleteById(id);

  static SmsRecordEntity _fromRow(SmsRecordRow row) => SmsRecordEntity(
        id: row.id,
        sender: row.sender,
        body: row.body,
        receivedAt: row.receivedAt,
        rawHash: row.rawHash,
        parseStatus: row.parseStatus,
        amount: row.amount,
        bankName: row.bankName,
        currency: row.currency,
        referenceNumber: row.referenceNumber,
        isLinked: row.isLinked,
        matchedOrderId: row.matchedOrderId,
      );
}

extension on SmsRecordEntity {
  SmsRecordEntity copyWith({int? id}) => SmsRecordEntity(
        id: id ?? this.id,
        sender: sender,
        body: body,
        receivedAt: receivedAt,
        rawHash: rawHash,
        parseStatus: parseStatus,
        amount: amount,
        bankName: bankName,
        currency: currency,
        referenceNumber: referenceNumber,
        isLinked: isLinked,
        matchedOrderId: matchedOrderId,
      );
}
