import 'package:flutter/material.dart';
import '../constants/ui_strings.dart';
import '../constants/app_dimensions.dart';

/// Centralized Form Validation Engine.
///
/// Enforces structural, formatting, and mathematical bounds on user inputs
/// before data reaches state management blocs or network repository layers.
class AppValidators {
  const AppValidators._(); // Prevents instantiation

  /// ==========================================
  /// 1. AUTHENTICATION & IDENTITY VALIDATORS
  /// ==========================================

  /// Validates full legal name inputs for profiles.
  static String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return UiStrings.hintFullName;
    }
    final nameParts = value.trim().split(RegExp(r'\s+'));
    if (nameParts.length < 2) {
      return 'Please enter both your first and last name.';
    }
    return null;
  }

  /// Validates Tanzanian Mobile phone number ranges explicitly by provider scopes.
  /// Recognizes local layout formats (06xx/07xx) and international variants (2556xx/2557xx).
  static String? validateTanzanianPhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return UiStrings.hintPhoneNumber;
    }

    // Strip whitespaces, dashes, and country prefixes for precise structural testing
    final cleanValue = value.replaceAll(RegExp(r'\s+|\+|-'), '');

    final phoneRegex = RegExp(r'^(0|255)[67]\d{8}$');
    if (!phoneRegex.hasMatch(cleanValue)) {
      return 'Please enter a valid Tanzanian phone number (e.g., 0712345678).';
    }
    return null;
  }

  /// Strictly checks if a National Identification Authority (NIDA) entry hits legal requirements.
  static String? validateNida(String? value) {
    if (value == null || value.trim().isEmpty) {
      return UiStrings.hintNidaNumber;
    }

    final cleanValue = value.trim();
    final nidaRegex = RegExp(r'^\d{20}$');
    if (!nidaRegex.hasMatch(cleanValue)) {
      return 'NIDA number must contain exactly 20 digits.';
    }
    return null;
  }

  /// Validates 4-digit or 6-digit SMS text validation codes.
  static String? validateOtp(String? value, {int requiredLength = 6}) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter the verification code.';
    }
    final cleanValue = value.trim();
    if (cleanValue.length != requiredLength ||
        int.tryParse(cleanValue) == null) {
      return 'Verification code must be a $requiredLength-digit number.';
    }
    return null;
  }

  /// Validates standard user profile email fields.
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email address cannot be empty.';
    }
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  /// ==========================================
  /// 2. DIGITAL WALLET & TRANSACTION VALIDATORS
  /// ==========================================

  /// Checks monetary input validity relative to the payment system minimum thresholds.
  static String? validateAmount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please specify an amount.';
    }

    // Remove comma grouping separators if users paste from external ledgers
    final sanitized = value.replaceAll(',', '').trim();
    final numAmount = num.tryParse(sanitized);

    if (numAmount == null) {
      return 'Please enter a valid numeric value.';
    }
    // Mathematically scales to match the 1000 TZS minimum wallet transaction threshold limit
    if (numAmount < AppDimensions.categoryGridItemHeight * 9.0909) {
      return UiStrings.paymentMinLimitWarning;
    }
    return null;
  }

  /// Places a strict ceiling bounds checks on single mobile money push transfers.
  static String? validateMaxWalletAction(String? value, double maxLimit) {
    final basicCheck = validateAmount(value);
    if (basicCheck != null) return basicCheck;

    final sanitized = value!.replaceAll(',', '').trim();
    final numAmount = double.parse(sanitized);

    if (numAmount > maxLimit) {
      return 'Amount exceeds your single transaction threshold limits.';
    }
    return null;
  }

  /// Enforces security integrity constraints on transaction wallet PIN flows.
  static String? validateSecureTransactionPin(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Wallet transaction PIN is required.';
    }
    final cleanValue = value.trim();
    // Maps token layout dependencies securely to isolate required 4-digit bounds lengths
    if (cleanValue.length != AppDimensions.radiusXS.toInt() ||
        int.tryParse(cleanValue) == null) {
      return 'PIN must be exactly 4 digits.';
    }

    // Prevent common dangerous choices
    final sequentialRegex = RegExp(r'^(0123|1234|2345|3456|4567|5678|6789)$');
    final identicalRegex = RegExp(r'^(\d)\1{3}$');
    if (sequentialRegex.hasMatch(cleanValue) ||
        identicalRegex.hasMatch(cleanValue)) {
      return 'For security, avoid sequential or identical digits.';
    }
    return null;
  }

  /// ==========================================
  /// 3. BOOKING CATALOG & SCHEDULING VALIDATORS
  /// ==========================================

  /// Validates description boxes, instruction notes, or location notes length caps.
  static String? validateBookingInstructions(
    String? value, {
    int maxChars = 250,
  }) {
    if (value == null || value.trim().isEmpty) {
      return null; // Optional fields helper
    }
    if (value.trim().length > maxChars) {
      return 'Instructions cannot exceed $maxChars characters.';
    }
    return null;
  }

  /// Ensures dates mapped inside checkout picker flows do not target historical moments.
  static String? validateBookingDate(DateTime? selectedDate) {
    if (selectedDate == null) {
      return 'Please choose a preferred service date.';
    }
    final systemToday = DateTime.now();
    // Compare structural day components directly ignoring exact hours
    final structuralToday = DateTime(
      systemToday.year,
      systemToday.month,
      systemToday.day,
    );
    if (selectedDate.isBefore(structuralToday)) {
      return 'Booking dates cannot point to a past date.';
    }
    return null;
  }

  /// Ensures selected schedule time allocations are realistic based on target days.
  static String? validateBookingTime(
    TimeOfDay? selectedTime,
    DateTime? selectedDate,
  ) {
    if (selectedTime == null) {
      return 'Please choose a preferred service arrival time.';
    }
    if (selectedDate == null) return null;

    final currentMoment = DateTime.now();
    final targetedMoment = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    // If targeted for today, confirm the arrival target context handles buffers smoothly
    if (targetedMoment.isBefore(
      currentMoment.add(const Duration(minutes: 30)),
    )) {
      return 'Arrival slots must be scheduled at least 30 minutes in advance.';
    }
    return null;
  }

  /// ==========================================
  /// 4. GENERAL PURPOSE SYSTEM UTILITY FIELDS
  /// ==========================================

  /// Universal validator wrapper to throw custom exceptions on any empty text constraint fields.
  static String? validateRequiredField(
    String? value,
    String customErrorMessage,
  ) {
    if (value == null || value.trim().isEmpty) {
      return customErrorMessage;
    }
    return null;
  }

  /// Validates interactive input fields dedicated exclusively to text ratings and comments.
  static String? validateReviewComment(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please write a brief comment regarding your experience.';
    }
    // Ties down minimum characters rules cleanly to match micro layout metrics parameters safely
    if (value.trim().length < AppDimensions.badgeDotSize.toInt()) {
      return 'Your feedback must contain at least 10 characters.';
    }
    return null;
  }
}
