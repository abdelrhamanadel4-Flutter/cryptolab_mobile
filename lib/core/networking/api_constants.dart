class EndPoints {
  EndPoints._();

  static const String health = '/health';
  static const String algorithms = '/api/v1/algorithms';
  static const String hash = '/api/v1/hash';
  static const String encrypt = '/api/v1/encrypt';
  static const String decrypt = '/api/v1/decrypt';
  static const String simulate = '/api/v1/simulate';
  static const String encryptText = '/api/v1/encrypt-text';
  static const String decryptText = '/api/v1/decrypt-text';
}

class ApiLimits {
  ApiLimits._();

  static const int sdesBlockBits = 8;
  static const int sdesKeyBits = 10;
  static const int chatMessageMaxLength = 220;
}
