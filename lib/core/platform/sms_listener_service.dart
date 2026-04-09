import 'package:helper_today/core/utils/sms_parser/models/parsed_sms.dart';

abstract class SmsListenerService {
  Stream<ParsedSms> get incomingMessages;
  Future<void> startListening();
  Future<void> stopListening();
}
