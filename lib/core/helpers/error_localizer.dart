import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';
import '../networking/api_error_model.dart';

/// Turns an [ApiErrorModel] into a localized, user-facing sentence.
String localizedError(BuildContext context, ApiErrorModel error) {
  final l10n = AppLocalizations.of(context)!;
  switch (error.code) {
    case 'invalid-email':
      return l10n.errInvalidEmail;
    case 'user-not-found':
      return l10n.errUserNotFound;
    case 'wrong-password':
    case 'invalid-credential':
    case 'invalid-login-credentials':
      return l10n.errWrongPassword;
    case 'email-already-in-use':
      return l10n.errEmailInUse;
    case 'weak-password':
      return l10n.errWeakPassword;
    case 'too-many-requests':
      return l10n.errTooManyRequests;
    case 'network-request-failed':
    case 'no_internet':
      return l10n.noInternetError;
    case 'not_configured':
      return l10n.errFirebaseNotReady;
    case 'timeout':
      return l10n.errTimeout;
    case 'connection':
      return l10n.errConnection;
    case 'server':
      return l10n.errServer;
    case 'unauthorized':
      return l10n.errUnauthorized;
    case 'forbidden':
      return l10n.errForbidden;
    case 'not_found':
      return l10n.errNotFound;
    case 'cancelled':
      return l10n.genericError;
    case 'chat_key':
      return l10n.errChatKey;
    case 'crypto':
      return l10n.errCryptoFailed;
    case 'validation':
      return error.message.isNotEmpty ? error.message : l10n.errValidation;
    case 'api':
      return error.message.isNotEmpty ? error.message : l10n.errValidation;
    default:
      return l10n.errUnknown;
  }
}
