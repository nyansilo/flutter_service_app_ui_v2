/// Centralized Local Storage & Cache Registry for the Home Services & Wallet Ecosystem.
///
/// Dictates the exact string tokens used to read, write, and invalidate records
/// across local persistence engines (e.g., SharedPreferences, Hive, or Flutter Secure Storage).
class StorageKeys {
  const StorageKeys._(); // Prevents instantiation

  /// ==========================================
  /// 1. SECURE VAULT KEYS (Flutter Secure Storage)
  /// These keys hold high-security cryptographic tokens and session anchors.
  /// ==========================================

  /// Encrypted JSON Web Token (JWT) sent alongside API requests for client clearance.
  static const String accessToken = 'secure_user_access_token';

  /// Long-lived token used to silently fetch an updated access token when it expires.
  static const String refreshToken = 'secure_user_refresh_token';

  /// Encrypted user verification credentials or biometric authentication preferences.
  static const String biometricPasskey = 'secure_biometric_passkey';

  /// ==========================================
  /// 2. USER SESSION & ONBOARDING STATES (Shared Preferences / Hive)
  /// ==========================================

  /// Tracks if a visitor has completed the onboarding introduction screen walkthrough.
  /// Expected type: [bool]
  static const String isFirstTimeUser = 'pref_is_first_time_user';

  /// Preserves the raw string identifier of the active application user account.
  /// Expected type: [String]
  static const String userId = 'cache_user_id';

  /// Stores a localized JSON string of the logged-in user's full profile details.
  /// Expected type: [String] (Serialized Map)
  static const String userProfileJson = 'cache_user_profile_json';

  /// ==========================================
  /// 3. APP ENGINE CONFIGURATIONS & PREFERENCES
  /// ==========================================

  /// Persists the active user design template mode choice ('light', 'dark', or 'system').
  /// Expected type: [String]
  static const String activeThemeMode = 'pref_active_theme_mode';

  /// Persists the language locale string setting selected by the user (e.g., 'en' or 'sw').
  /// Expected type: [String]
  static const String appLanguageLocale = 'pref_app_language_locale';

  /// ==========================================
  /// 4. DIGITAL WALLET METRIC CACHES (Offline-First UI Syncing)
  /// ==========================================

  /// Caches the last verified balance locally to show immediately on app launch.
  /// Expected type: [double]
  static const String cachedWalletBalance = 'cache_wallet_balance_amount';

  /// Box name or storage reference token for the historical transaction ledger list.
  static const String cachedTransactionLedger = 'cache_transaction_ledger_box';

  /// ==========================================
  /// 5. SERVICE CATALOGS & LOCATION CACHES
  /// ==========================================

  /// Caches downstream service options and categories to skip unnecessary API requests.
  static const String cachedServiceCategories = 'cache_service_categories_list';

  /// Stores a history of text strings entered by the user in the search feed layout.
  /// Expected type: [List<String>]
  static const String serviceSearchHistory = 'cache_service_search_history';

  /// Tracks the last successfully fetched geocoordinates of the customer.
  static const String cachedLastKnownLatitude = 'cache_last_latitude';
  static const String cachedLastKnownLongitude = 'cache_last_longitude';
}
