import '../../l10n/app_localizations.dart';

/// Form validators shared by every feature.
class AppValidators {
  AppValidators._();

  static String? required(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return l10n.requiredField;
    return null;
  }

  static String? email(String? value, AppLocalizations l10n) {
    final empty = required(value, l10n);
    if (empty != null) return empty;
    final regex = RegExp(
      r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)+$",
    );
    if (!regex.hasMatch(value!.trim())) return l10n.invalidEmail;
    return null;
  }

  static String? password(String? value, AppLocalizations l10n) {
    final empty = required(value, l10n);
    if (empty != null) return empty;
    if (value!.length < 8) return l10n.passwordTooShort;
    return null;
  }

  static String? confirmPassword(
    String? value,
    String? password,
    AppLocalizations l10n,
  ) {
    final empty = required(value, l10n);
    if (empty != null) return empty;
    if (value != password) return l10n.passwordMismatch;
    return null;
  }

  static String? binary(String? value, int length, AppLocalizations l10n) {
    final empty = required(value, l10n);
    if (empty != null) return empty;
    final trimmed = value!.trim();
    if (trimmed.length != length || !RegExp(r'^[01]+$').hasMatch(trimmed)) {
      return length == 8 ? l10n.validationBinary8 : l10n.validationBinary10;
    }
    return null;
  }

  static String? nonNegativeInteger(String? value, AppLocalizations l10n) {
    final empty = required(value, l10n);
    if (empty != null) return empty;
    final parsed = int.tryParse(value!.trim());
    if (parsed == null || parsed < 0) return l10n.validationInteger;
    return null;
  }

  static String? prime(String? value, AppLocalizations l10n) {
    final empty = required(value, l10n);
    if (empty != null) return empty;
    final parsed = int.tryParse(value!.trim());
    if (parsed == null || parsed <= 2 || !isPrime(parsed)) {
      return l10n.validationPrime;
    }
    return null;
  }

  static String? base(String? value, int prime, AppLocalizations l10n) {
    final empty = required(value, l10n);
    if (empty != null) return empty;
    final parsed = int.tryParse(value!.trim());
    if (parsed == null || parsed <= 1 || parsed >= prime) {
      return l10n.validationBase;
    }
    return null;
  }

  static String? positiveInteger(String? value, AppLocalizations l10n) {
    final empty = required(value, l10n);
    if (empty != null) return empty;
    final parsed = int.tryParse(value!.trim());
    if (parsed == null || parsed <= 0) return l10n.validationPrivate;
    return null;
  }

  static bool isPrime(int value) {
    if (value < 2) return false;
    if (value % 2 == 0) return value == 2;
    for (var i = 3; i * i <= value; i += 2) {
      if (value % i == 0) return false;
    }
    return true;
  }
}
