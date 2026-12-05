import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../repo/auth_repository.dart';

@injectable
class SendPasswordResetUseCase {
  final AuthRepository _repository;

  SendPasswordResetUseCase(this._repository);

  Future<ApiResult<void>> invoke(String email) =>
      _repository.sendPasswordReset(email);
}
