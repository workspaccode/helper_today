import 'dart:io';

import 'package:android_sms_reader/android_sms_reader.dart' as sms_reader;
import 'package:flutter/foundation.dart';
import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:helper_today/core/constants/bank_constants.dart';
import 'package:helper_today/core/platform/sms_inbox_service.dart';
import 'package:helper_today/core/platform/sms_listener_service.dart';
import 'package:helper_today/core/platform/sms_permission_service.dart';
import 'package:helper_today/core/utils/sms_parser/models/parsed_sms.dart';
import 'package:helper_today/core/utils/sms_parser/sms_parser.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rxdart/rxdart.dart';

/// ── Permission Service ──────────────────────────────────────────────────────

@Injectable(as: SmsPermissionService)
class AndroidSmsPermissionService implements SmsPermissionService {
  @override
  Future<bool> hasPermission() async {
    if (!Platform.isAndroid) return false;
    return (await Permission.sms.status).isGranted;
  }

  @override
  Future<bool> requestPermission() async {
    if (!Platform.isAndroid) return false;
    return (await Permission.sms.request()).isGranted;
  }
}

/// ── Listener Service (real-time) ────────────────────────────────────────────

@Injectable(as: SmsListenerService)
class AndroidSmsListenerService implements SmsListenerService {
  final _controller = BehaviorSubject<ParsedSms>();

  @override
  Stream<ParsedSms> get incomingMessages => _controller.stream;

  @override
  Future<void> startListening() async {
    if (!Platform.isAndroid) return;
    try {
      sms_reader.AndroidSMSReader.observeIncomingMessages().listen(
        (sms) {
          final sender = sms.address ?? '';
          if (!BankConstants.isBankSender(sender)) return;
          final parsed = SmsParser.parse(
            sender: sender,
            body: sms.body ?? '',
            receivedAt: DateTime.fromMillisecondsSinceEpoch(sms.date),
          );
          if (parsed.isValid) _controller.add(parsed);
        },
        onError: (e) => debugPrint('SMS listener error: $e'),
      );
    } catch (e) {
      debugPrint('SMS startListening error: $e');
    }
  }

  @override
  Future<void> stopListening() async {
    await _controller.close();
  }
}

/// ── Inbox Service (batch sync) ───────────────────────────────────────────────

@Injectable(as: SmsInboxService)
class AndroidSmsInboxService implements SmsInboxService {
  @override
  Future<List<ParsedSms>> syncBankMessages({int limit = 100}) async {
    if (!Platform.isAndroid) return [];
    try {
      final query = SmsQuery();
      final messages = await query.querySms(
        kinds: [SmsQueryKind.inbox],
        count: limit,
      );

      final results = <ParsedSms>[];
      for (final msg in messages) {
        final sender = msg.sender ?? '';
        if (!BankConstants.isBankSender(sender)) continue;

        final parsed = SmsParser.parse(
          sender: sender,
          body: msg.body ?? '',
          receivedAt: msg.dateSent ?? DateTime.now(),
        );
        if (parsed.isValid) results.add(parsed);
      }
      return results;
    } catch (e) {
      debugPrint('SMS inbox sync error: $e');
      return [];
    }
  }
}
