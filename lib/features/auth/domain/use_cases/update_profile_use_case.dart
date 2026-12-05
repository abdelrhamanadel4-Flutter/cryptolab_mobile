import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../entities/app_user.dart';
import '../repo/auth_repository.dart';

@injectable
class UpdateProfileUseCase {
  final AuthRepository _repository;

  UpdateProfileUseCase(this._repository);

  Future<ApiResult<AppUser>> invoke({
    String? displayName,
    String? photoUrl,
  }) => _repository.updateProfile(
    displayName: displayName,
    photoUrl: photoUrl,
  );
}
