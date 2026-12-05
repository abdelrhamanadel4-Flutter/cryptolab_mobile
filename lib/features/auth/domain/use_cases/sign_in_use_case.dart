import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../entities/app_user.dart';
import '../repo/auth_repository.dart';

@injectable
class SignInUseCase {
  final AuthRepository _repository;

  SignInUseCase(this._repository);

  Future<ApiResult<AppUser>> invoke({
    required String email,
    required String password,
  }) => _repository.signIn(email: email, password: password);
}
