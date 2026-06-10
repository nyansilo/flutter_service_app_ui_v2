import 'package:flutter/foundation.dart';

/// Exhaustive immutable security vault for the Home Services App ecosystem.
///
/// Intercepts configuration states directly from the target binary layer,
/// separating keys dynamically by execution context (Dev vs. Prod) and client platform (Android vs. iOS).
class AppSecrets {
  const AppSecrets._();

  /// ==========================================
  /// INTERNAL ENVIRONMENT FLAG INTERCEPTORS
  /// ==========================================
  static const String environment = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'development',
  );

  // SMS Gateway Pipeline Injections
  static const String _smsKeyDev = String.fromEnvironment('SMS_API_KEY_DEV');
  static const String _smsKeyProd = String.fromEnvironment('SMS_API_KEY_PROD');
  static const String smsSenderId = String.fromEnvironment(
    'SMS_SENDER_ID',
    defaultValue: 'INFO',
  );

  // Payment Gateway Aggregator Injections
  static const String _paymentVendorDev = String.fromEnvironment(
    'PAYMENT_VENDOR_ID_DEV',
  );
  static const String _paymentVendorProd = String.fromEnvironment(
    'PAYMENT_VENDOR_ID_PROD',
  );
  static const String _paymentSecretDev = String.fromEnvironment(
    'PAYMENT_SECRET_TOKEN_DEV',
  );
  static const String _paymentSecretProd = String.fromEnvironment(
    'PAYMENT_SECRET_TOKEN_PROD',
  );

  // Maps Infrastructure Injections
  static const String _mapsAndroid = String.fromEnvironment(
    'MAPS_API_KEY_ANDROID',
  );
  static const String _mapsIos = String.fromEnvironment('MAPS_API_KEY_IOS');

  // Push Notification Signal Injections
  static const String _pushIdDev = String.fromEnvironment('PUSH_APP_ID_DEV');
  static const String _pushIdProd = String.fromEnvironment('PUSH_APP_ID_PROD');

  // Telemetry Performance Injections
  static const String sentryDsn = String.fromEnvironment('SENTRY_DSN_PROD');

  /// ==========================================
  /// PUBLIC SECURE RESOLVER ROUTERS
  /// ==========================================

  /// Resolves target verification SMS pipeline authentication keys.
  static String get smsApiKey {
    if (kReleaseMode) {
      _assertKeyNotEmpty(_smsKeyProd, 'PRODUCTION_SMS_API_KEY');
      return _smsKeyProd;
    }
    return _smsKeyDev.isNotEmpty ? _smsKeyDev : 'mock_dev_sms_key';
  }

  /// Resolves the payment integration identification parameter.
  static String get paymentVendorId {
    if (kReleaseMode) {
      _assertKeyNotEmpty(_paymentVendorProd, 'PRODUCTION_PAYMENT_VENDOR_ID');
      return _paymentVendorProd;
    }
    return _paymentVendorDev.isNotEmpty ? _paymentVendorDev : 'mock_dev_vendor';
  }

  /// Resolves the payment signature secret token safely used to compute HMAC authentication hashes.
  static String get paymentSecretToken {
    if (kReleaseMode) {
      _assertKeyNotEmpty(_paymentSecretProd, 'PRODUCTION_PAYMENT_SECRET_TOKEN');
      return _paymentSecretProd;
    }
    return _paymentSecretDev.isNotEmpty
        ? _paymentSecretDev
        : 'mock_dev_secret_token';
  }

  /// Resolves the specific Google Maps API token based on active platform runtime compilation.
  ///
  /// This accommodates API console credential rules, where keys should be restricted
  /// separately by Android Package Name or iOS Bundle Identifier.
  static String get mapsApiKey {
    if (defaultTargetPlatform == TargetPlatform.android) {
      _assertKeyNotEmpty(_mapsAndroid, 'MAPS_API_KEY_ANDROID');
      return _mapsAndroid;
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      _assertKeyNotEmpty(_mapsIos, 'MAPS_API_KEY_IOS');
      return _mapsIos;
    }
    return '';
  }

  /// Resolves targeted push notification channel reference identifications.
  static String get pushAppId {
    if (kReleaseMode) {
      _assertKeyNotEmpty(_pushIdProd, 'PRODUCTION_PUSH_APP_ID');
      return _pushIdProd;
    }
    return _pushIdDev.isNotEmpty ? _pushIdDev : 'mock_dev_push_id';
  }

  /// ==========================================
  /// DEFENSIVE STRUCTURAL INTEGRITY UTILITIES
  /// ==========================================
  static void _assertKeyNotEmpty(String key, String keyIdentifier) {
    if (key.isEmpty) {
      throw StateError(
        'CRITICAL ARTIFACT ERROR: The initialization parameter "$keyIdentifier" '
        'is completely blank inside your compilation secret matrix file configuration layer.',
      );
    }
  }
}
