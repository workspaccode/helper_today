import 'dart:io';

import 'package:injectable/injectable.dart';

/// On iOS, bank SMS reading is unavailable. This service tracks whether the
/// user has acknowledged the manual-entry flow during onboarding.
@lazySingleton
class ManualEntryService {
  bool get isManualEntryPlatform => Platform.isIOS;
}
