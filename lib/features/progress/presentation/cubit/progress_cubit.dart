import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_error_model.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../../../features/auth/presentation/cubit/auth_state.dart';
import '../../../../features/progress/domain/entities/lesson_progress.dart';
import '../../../../features/progress/domain/use_cases/get_lesson_progress_use_case.dart';
import '../../../../features/progress/domain/use_cases/set_lesson_progress_use_case.dart';
import 'progress_state.dart';

@lazySingleton
class ProgressCubit extends Cubit<ProgressState> {
  final AuthCubit _authCubit;
  final GetLessonProgressUseCase _getProgressUseCase;
  final SetLessonProgressUseCase _setProgressUseCase;

  StreamSubscription<AuthState>? _authSubscription;
  String? _loadedUid;

  ProgressCubit(
    this._authCubit,
    this._getProgressUseCase,
    this._setProgressUseCase,
  ) : super(const ProgressState.initial()) {
    _syncWithAuth(_authCubit.state);
    _authSubscription = _authCubit.stream.listen(_syncWithAuth);
  }

  void _syncWithAuth(AuthState auth) {
    if (auth.status == AuthStatus.unconfigured) {
      _loadedUid = null;
      emit(
        const ProgressState(
          status: ProgressStatus.unconfigured,
          byLessonId: {},
        ),
      );
      return;
    }
    if (!auth.isAuthenticated) {
      _loadedUid = null;
      emit(
        const ProgressState(
          status: ProgressStatus.unauthenticated,
          byLessonId: {},
        ),
      );
      return;
    }
    final uid = auth.user!.uid;
    if (_loadedUid == uid && state.status == ProgressStatus.ready) return;
    _loadedUid = uid;
    load(uid);
  }

  Future<void> load([String? uid]) async {
    final targetUid = uid ?? _authCubit.state.user?.uid;
    if (targetUid == null) {
      emit(
        state.copyWith(status: ProgressStatus.unauthenticated),
      );
      return;
    }
    emit(
      state.copyWith(
        status: ProgressStatus.loading,
        clearError: true,
        isSaving: false,
      ),
    );
    final result = await _getProgressUseCase.invoke(targetUid);
    result.when(
      success: (items) {
        emit(
          ProgressState(
            status: ProgressStatus.ready,
            byLessonId: {for (final item in items) item.lessonId: item},
          ),
        );
      },
      failure: (error) {
        if (error.code == 'not_configured') {
          emit(const ProgressState(status: ProgressStatus.unconfigured));
          return;
        }
        emit(
          state.copyWith(
            status: ProgressStatus.error,
            error: error,
          ),
        );
      },
    );
  }

  /// Returns true when the change was persisted.
  Future<bool> setCompleted({
    required String lessonId,
    required String algorithmId,
    required bool completed,
  }) async {
    final uid = _authCubit.state.user?.uid;
    if (uid == null) {
      emit(
        state.copyWith(
          error: const ApiErrorModel(
            code: 'unauthorized',
            message: 'Sign in to save progress',
          ),
        ),
      );
      return false;
    }

    final previous = state.byLessonId;
    final optimistic = Map<String, LessonProgress>.from(previous);
    optimistic[lessonId] = LessonProgress(
      lessonId: lessonId,
      algorithmId: algorithmId,
      completed: completed,
      updatedAt: DateTime.now(),
    );
    emit(
      state.copyWith(
        byLessonId: optimistic,
        isSaving: true,
        status: ProgressStatus.ready,
        clearError: true,
      ),
    );

    final result = await _setProgressUseCase.invoke(
      uid: uid,
      lessonId: lessonId,
      algorithmId: algorithmId,
      completed: completed,
    );

    var success = false;
    result.when(
      success: (_) {
        success = true;
        emit(state.copyWith(isSaving: false));
      },
      failure: (error) {
        emit(
          state.copyWith(
            byLessonId: previous,
            isSaving: false,
            error: error,
          ),
        );
      },
    );
    return success;
  }

  Future<void> refresh() => load();

  void clearError() {
    if (state.error != null) emit(state.copyWith(clearError: true));
  }

  @override
  Future<void> close() async {
    await _authSubscription?.cancel();
    return super.close();
  }
}
