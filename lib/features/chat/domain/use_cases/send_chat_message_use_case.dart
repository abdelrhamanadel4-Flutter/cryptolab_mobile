import 'package:injectable/injectable.dart';

import '../../../../core/crypto/sdes_cipher.dart';
import '../../../../core/networking/api_error_model.dart';
import '../../../../core/networking/api_result.dart';
import '../repo/chat_repository.dart';

@injectable
class SendChatMessageUseCase {
  final ChatRepository _repository;

  SendChatMessageUseCase(this._repository);

  Future<ApiResult<void>> invoke({
    required String conversationId,
    required String recipientId,
    required String message,
    required String key,
  }) async {
    try {
      final ciphertext = SdesCipher.encryptText(message, key);
      return _repository.sendEncryptedMessage(
        conversationId: conversationId,
        recipientId: recipientId,
        ciphertext: ciphertext,
      );
    } on FormatException catch (error) {
      return ApiResult.failure(
        ApiErrorModel(code: 'invalid_key', message: error.message),
      );
    } catch (error) {
      return ApiResult.failure(
        ApiErrorModel(code: 'encryption_failed', message: error.toString()),
      );
    }
  }
}
