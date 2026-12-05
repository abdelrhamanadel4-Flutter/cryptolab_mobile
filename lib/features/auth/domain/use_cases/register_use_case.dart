import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../entities/app_user.dart';
import '../repo/auth_repository.dart';

@injectable
class RegisterUseCase {
  final AuthRepository _repository;

  RegisterUseCase(this._repository);

  Future<ApiResult<AppUser>> invoke({
    required String name,
    required String email,
    required String password,
  }) => _repository.register(name: name, email: email, password: password);
}
