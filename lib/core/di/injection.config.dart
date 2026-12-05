// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cryptolab_mobile/core/networking/api_service.dart' as _i205;
import 'package:cryptolab_mobile/core/networking/dio_module.dart' as _i222;
import 'package:cryptolab_mobile/core/routing/main_shell.dart' as _i782;
import 'package:cryptolab_mobile/features/auth/data/data_sources/remote/auth_remote_data_source.dart'
    as _i341;
import 'package:cryptolab_mobile/features/auth/data/data_sources/remote/auth_remote_data_source_impl.dart'
    as _i226;
import 'package:cryptolab_mobile/features/auth/data/repo/auth_repository_impl.dart'
    as _i110;
import 'package:cryptolab_mobile/features/auth/domain/repo/auth_repository.dart'
    as _i526;
import 'package:cryptolab_mobile/features/auth/domain/use_cases/register_use_case.dart'
    as _i241;
import 'package:cryptolab_mobile/features/auth/domain/use_cases/send_password_reset_use_case.dart'
    as _i346;
import 'package:cryptolab_mobile/features/auth/domain/use_cases/sign_in_use_case.dart'
    as _i748;
import 'package:cryptolab_mobile/features/auth/domain/use_cases/sign_out_use_case.dart'
    as _i649;
import 'package:cryptolab_mobile/features/auth/domain/use_cases/update_profile_use_case.dart'
    as _i135;
import 'package:cryptolab_mobile/features/auth/presentation/cubit/auth_cubit.dart'
    as _i837;
import 'package:cryptolab_mobile/features/chat/data/data_sources/remote/chat_remote_data_source.dart'
    as _i318;
import 'package:cryptolab_mobile/features/chat/data/data_sources/remote/chat_remote_data_source_impl.dart'
    as _i1019;
import 'package:cryptolab_mobile/features/chat/data/repo/chat_repository_impl.dart'
    as _i102;
import 'package:cryptolab_mobile/features/chat/domain/repo/chat_repository.dart'
    as _i447;
import 'package:cryptolab_mobile/features/chat/domain/use_cases/send_chat_message_use_case.dart'
    as _i484;
import 'package:cryptolab_mobile/features/chat/presentation/cubit/chat_cubit.dart'
    as _i942;
import 'package:cryptolab_mobile/features/crypto/data/data_sources/remote/crypto_remote_data_source.dart'
    as _i751;
import 'package:cryptolab_mobile/features/crypto/data/data_sources/remote/crypto_remote_data_source_impl.dart'
    as _i738;
import 'package:cryptolab_mobile/features/crypto/data/repo/crypto_repository_impl.dart'
    as _i381;
import 'package:cryptolab_mobile/features/crypto/domain/repo/crypto_repository.dart'
    as _i918;
import 'package:cryptolab_mobile/features/crypto/domain/use_cases/check_health_use_case.dart'
    as _i688;
import 'package:cryptolab_mobile/features/crypto/domain/use_cases/decrypt_text_use_case.dart'
    as _i30;
import 'package:cryptolab_mobile/features/crypto/domain/use_cases/decrypt_use_case.dart'
    as _i339;
import 'package:cryptolab_mobile/features/crypto/domain/use_cases/encrypt_text_use_case.dart'
    as _i230;
import 'package:cryptolab_mobile/features/crypto/domain/use_cases/encrypt_use_case.dart'
    as _i544;
import 'package:cryptolab_mobile/features/crypto/domain/use_cases/get_algorithms_use_case.dart'
    as _i708;
import 'package:cryptolab_mobile/features/crypto/domain/use_cases/hash_text_use_case.dart'
    as _i51;
import 'package:cryptolab_mobile/features/crypto/domain/use_cases/simulate_algorithm_use_case.dart'
    as _i265;
import 'package:cryptolab_mobile/features/crypto/domain/use_cases/simulate_dh_use_case.dart'
    as _i383;
import 'package:cryptolab_mobile/features/learning/data/data_sources/local/lesson_local_data_source.dart'
    as _i888;
import 'package:cryptolab_mobile/features/learning/data/repo/lesson_repository_impl.dart'
    as _i447;
import 'package:cryptolab_mobile/features/learning/domain/repo/lesson_repository.dart'
    as _i328;
import 'package:cryptolab_mobile/features/learning/domain/use_cases/get_lesson_catalog_use_case.dart'
    as _i135;
import 'package:cryptolab_mobile/features/progress/data/data_sources/remote/progress_remote_data_source.dart'
    as _i636;
import 'package:cryptolab_mobile/features/progress/data/data_sources/remote/progress_remote_data_source_impl.dart'
    as _i749;
import 'package:cryptolab_mobile/features/progress/data/repo/progress_repository_impl.dart'
    as _i488;
import 'package:cryptolab_mobile/features/progress/domain/repo/progress_repository.dart'
    as _i147;
import 'package:cryptolab_mobile/features/progress/domain/use_cases/get_lesson_progress_use_case.dart'
    as _i927;
import 'package:cryptolab_mobile/features/progress/domain/use_cases/set_lesson_progress_use_case.dart'
    as _i485;
import 'package:cryptolab_mobile/features/progress/presentation/cubit/progress_cubit.dart'
    as _i918;
import 'package:cryptolab_mobile/features/quiz/data/data_sources/remote/quiz_remote_data_source.dart'
    as _i817;
import 'package:cryptolab_mobile/features/quiz/data/data_sources/remote/quiz_remote_data_source_impl.dart'
    as _i843;
import 'package:cryptolab_mobile/features/quiz/data/repo/quiz_repository_impl.dart'
    as _i868;
import 'package:cryptolab_mobile/features/quiz/domain/repo/quiz_repository.dart'
    as _i557;
import 'package:cryptolab_mobile/features/quiz/domain/use_cases/get_quiz_history_use_case.dart'
    as _i338;
import 'package:cryptolab_mobile/features/quiz/domain/use_cases/save_quiz_attempt_use_case.dart'
    as _i292;
import 'package:cryptolab_mobile/features/quiz/presentation/cubit/quiz_cubit.dart'
    as _i178;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio());
    gh.lazySingleton<_i782.NavCubit>(() => _i782.NavCubit());
    gh.factory<_i318.ChatRemoteDataSource>(
      () => _i1019.ChatRemoteDataSourceImpl(),
    );
    gh.factory<_i817.QuizRemoteDataSource>(
      () => _i843.QuizRemoteDataSourceImpl(),
    );
    gh.lazySingleton<_i205.CryptoApiService>(
      () => dioModule.cryptoApiService(gh<_i361.Dio>()),
    );
    gh.factory<_i636.ProgressRemoteDataSource>(
      () => _i749.ProgressRemoteDataSourceImpl(),
    );
    gh.factory<_i341.AuthRemoteDataSource>(
      () => _i226.AuthRemoteDataSourceImpl(),
    );
    gh.factory<_i888.LessonLocalDataSource>(
      () => _i888.LessonLocalDataSourceImpl(),
    );
    gh.factory<_i147.ProgressRepository>(
      () => _i488.ProgressRepositoryImpl(gh<_i636.ProgressRemoteDataSource>()),
    );
    gh.factory<_i328.LessonRepository>(
      () => _i447.LessonRepositoryImpl(gh<_i888.LessonLocalDataSource>()),
    );
    gh.factory<_i135.GetLessonCatalogUseCase>(
      () => _i135.GetLessonCatalogUseCase(gh<_i328.LessonRepository>()),
    );
    gh.factory<_i557.QuizRepository>(
      () => _i868.QuizRepositoryImpl(gh<_i817.QuizRemoteDataSource>()),
    );
    gh.factory<_i927.GetLessonProgressUseCase>(
      () => _i927.GetLessonProgressUseCase(gh<_i147.ProgressRepository>()),
    );
    gh.factory<_i485.SetLessonProgressUseCase>(
      () => _i485.SetLessonProgressUseCase(gh<_i147.ProgressRepository>()),
    );
    gh.factory<_i751.CryptoRemoteDataSource>(
      () => _i738.CryptoRemoteDataSourceImpl(gh<_i205.CryptoApiService>()),
    );
    gh.factory<_i526.AuthRepository>(
      () => _i110.AuthRepositoryImpl(gh<_i341.AuthRemoteDataSource>()),
    );
    gh.factory<_i918.CryptoRepository>(
      () => _i381.CryptoRepositoryImpl(gh<_i751.CryptoRemoteDataSource>()),
    );
    gh.factory<_i338.GetQuizHistoryUseCase>(
      () => _i338.GetQuizHistoryUseCase(gh<_i557.QuizRepository>()),
    );
    gh.factory<_i292.SaveQuizAttemptUseCase>(
      () => _i292.SaveQuizAttemptUseCase(gh<_i557.QuizRepository>()),
    );
    gh.factory<_i688.CheckHealthUseCase>(
      () => _i688.CheckHealthUseCase(gh<_i918.CryptoRepository>()),
    );
    gh.factory<_i30.DecryptTextUseCase>(
      () => _i30.DecryptTextUseCase(gh<_i918.CryptoRepository>()),
    );
    gh.factory<_i339.DecryptUseCase>(
      () => _i339.DecryptUseCase(gh<_i918.CryptoRepository>()),
    );
    gh.factory<_i230.EncryptTextUseCase>(
      () => _i230.EncryptTextUseCase(gh<_i918.CryptoRepository>()),
    );
    gh.factory<_i544.EncryptUseCase>(
      () => _i544.EncryptUseCase(gh<_i918.CryptoRepository>()),
    );
    gh.factory<_i708.GetAlgorithmsUseCase>(
      () => _i708.GetAlgorithmsUseCase(gh<_i918.CryptoRepository>()),
    );
    gh.factory<_i51.HashTextUseCase>(
      () => _i51.HashTextUseCase(gh<_i918.CryptoRepository>()),
    );
    gh.factory<_i265.SimulateAlgorithmUseCase>(
      () => _i265.SimulateAlgorithmUseCase(gh<_i918.CryptoRepository>()),
    );
    gh.factory<_i383.SimulateDhUseCase>(
      () => _i383.SimulateDhUseCase(gh<_i918.CryptoRepository>()),
    );
    gh.factory<_i447.ChatRepository>(
      () => _i102.ChatRepositoryImpl(
        gh<_i318.ChatRemoteDataSource>(),
        gh<_i526.AuthRepository>(),
      ),
    );
    gh.factory<_i241.RegisterUseCase>(
      () => _i241.RegisterUseCase(gh<_i526.AuthRepository>()),
    );
    gh.factory<_i346.SendPasswordResetUseCase>(
      () => _i346.SendPasswordResetUseCase(gh<_i526.AuthRepository>()),
    );
    gh.factory<_i748.SignInUseCase>(
      () => _i748.SignInUseCase(gh<_i526.AuthRepository>()),
    );
    gh.factory<_i649.SignOutUseCase>(
      () => _i649.SignOutUseCase(gh<_i526.AuthRepository>()),
    );
    gh.factory<_i135.UpdateProfileUseCase>(
      () => _i135.UpdateProfileUseCase(gh<_i526.AuthRepository>()),
    );
    gh.lazySingleton<_i837.AuthCubit>(
      () => _i837.AuthCubit(
        gh<_i526.AuthRepository>(),
        gh<_i748.SignInUseCase>(),
        gh<_i241.RegisterUseCase>(),
        gh<_i649.SignOutUseCase>(),
        gh<_i346.SendPasswordResetUseCase>(),
        gh<_i135.UpdateProfileUseCase>(),
      ),
    );
    gh.factory<_i484.SendChatMessageUseCase>(
      () => _i484.SendChatMessageUseCase(gh<_i447.ChatRepository>()),
    );
    gh.factory<_i942.ChatCubit>(
      () => _i942.ChatCubit(
        gh<_i447.ChatRepository>(),
        gh<_i526.AuthRepository>(),
        gh<_i484.SendChatMessageUseCase>(),
      ),
    );
    gh.lazySingleton<_i918.ProgressCubit>(
      () => _i918.ProgressCubit(
        gh<_i837.AuthCubit>(),
        gh<_i927.GetLessonProgressUseCase>(),
        gh<_i485.SetLessonProgressUseCase>(),
      ),
    );
    gh.factory<_i178.QuizCubit>(
      () => _i178.QuizCubit(
        gh<_i837.AuthCubit>(),
        gh<_i338.GetQuizHistoryUseCase>(),
        gh<_i292.SaveQuizAttemptUseCase>(),
      ),
    );
    return this;
  }
}

class _$DioModule extends _i222.DioModule {}
