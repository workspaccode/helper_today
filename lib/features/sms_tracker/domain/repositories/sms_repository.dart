import 'package:helper_today/features/sms_tracker/domain/entities/sms_record_entity.dart';

abstract class SmsRepository {
  Stream<List<SmsRecordEntity>> watchAll();
  Stream<List<SmsRecordEntity>> watchUnlinked();
  Future<int> saveRecord(SmsRecordEntity record);
  Future<void> markLinked(int id, int orderId);
  Future<SmsRecordEntity?> findByHash(String hash);
  Future<List<SmsRecordEntity>> syncInbox({int limit = 100});
  Future<void> delete(int id);
}
