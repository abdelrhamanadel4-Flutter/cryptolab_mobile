/// UI-facing error value used by every repository result.
class ApiErrorModel {
  final String code;
  final String message;
  final int? statusCode;
  final List<String> details;

  const ApiErrorModel({
    required this.code,
    required this.message,
    this.statusCode,
    this.details = const [],
  });

  const ApiErrorModel.unknown([this.message = 'Unexpected error'])
    : code = 'unknown',
      statusCode = null,
      details = const [];

  bool get isNetwork => code == 'no_internet' || code == 'connection';

  bool get isTimeout => code == 'timeout';

  @override
  String toString() =>
      'ApiErrorModel(code: $code, statusCode: $statusCode, message: $message)';
}
