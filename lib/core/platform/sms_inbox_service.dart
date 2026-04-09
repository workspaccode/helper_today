import 'package:helper_today/core/utils/sms_parser/models/parsed_sms.dart';

abstract class SmsInboxService {
  Future<List<ParsedSms>> syncBankMessages({int limit = 100});
}
