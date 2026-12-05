import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../repo/auth_repository.dart';

@injectable
class SignOutUseCase {
  final AuthRepository _repository;

  SignOutUseCase(this._repository);

  Future<ApiResult<void>> invoke() => _repository.signOut();
}
