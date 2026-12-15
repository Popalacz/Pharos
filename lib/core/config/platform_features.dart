import 'package:flutter/foundation.dart';
import 'package:pharos/core/api/api_config.dart';

/// Tells which native integrations are usable in the current run.
///
/// Firebase, the local database and deep links do not work on the web build and are not
/// needed in the offline demo, so callers skip them instead of failing at startup.
class PlatformFeatures {
  PlatformFeatures._();

  static bool get isFirebaseAvailable => !kIsWeb && !ApiConfig.isDemoMode;

  static bool get isLocalDatabaseAvailable => !kIsWeb && !ApiConfig.isDemoMode;

  static bool get isDeepLinkAvailable => !kIsWeb && !ApiConfig.isDemoMode;

  /// Local notifications (replacement reminders) are not available on the web build.
  static bool get isLocalNotificationAvailable => !kIsWeb;

  /// Biometric confirmation is not available on the web or in the demo.
  static bool get isBiometricAvailable => !kIsWeb && !ApiConfig.isDemoMode;
}
