import 'package:flutter/foundation.dart';

/// Centralized endpoint engine for the Home Services App ecosystem.
///
/// This class is strictly uninstantiable and utilizes compile-time constants
/// driven by compile-time environment flags (--dark-define).
class ApiEndpoints {
  // Sealed constructor to guarantee complete static-only utility usage
  const ApiEndpoints._();

  /// ==========================================
  /// ENVIRONMENT CONFIGURATION MANAGEMENT
  /// ==========================================

  // Safely intercept compile-time arguments passed via:
  // flutter run --dart-define=APP_ENV=production
  static const String _currentEnv = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'development',
  );

  static const String _devBaseUrl = 'https://api.dev.homeservices.co.tz/api/v1';
  static const String _stageBaseUrl =
      'https://api.staging.homeservices.co.tz/api/v1';
  static const String _prodBaseUrl = 'https://api.homeservices.co.tz/api/v1';

  /// Resolves the absolute server boundary dynamically based on environmental contexts.
  static String get baseUrl {
    if (kReleaseMode) {
      return _prodBaseUrl; // Absolute safety fallback for production builds
    }

    switch (_currentEnv.toLowerCase()) {
      case 'production':
        return _prodBaseUrl;
      case 'staging':
        return _stageBaseUrl;
      case 'development':
      default:
        return _devBaseUrl;
    }
  }

  /// ==========================================
  /// AUTHENTICATION SEGMENT CORES
  /// ==========================================
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String verifyOtp = '/auth/verify-otp';
  static const String refreshToken = '/auth/refresh-token';
  static const String logout = '/auth/logout';

  /// ==========================================
  /// DIGITAL WALLET & TRANSACTION SEGMENTS
  /// ==========================================
  static const String walletBalance = '/wallet/balance';
  static const String transactionLedger = '/wallet/transactions';
  static const String initiateTopUp =
      '/wallet/topup/initiate'; // Triggers Mobile Money STK push pipelines
  static const String verifyTransaction =
      '/wallet/topup/verify/'; // Append actual reference query string

  /// ==========================================
  /// SERVICES & BOOKINGS SEGMENTS
  /// ==========================================
  static const String serviceCategories = '/services/categories';
  static const String providerList = '/services/providers';
  static const String activeBookings = '/bookings/active';
  static const String bookingHistory = '/bookings/history';
  static const String createBooking = '/bookings/create';
}
