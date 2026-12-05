import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/firebase/firebase_service.dart';
import '../../../../../core/networking/api_error_model.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../domain/entities/lesson_progress.dart';
import 'progress_remote_data_source.dart';

@Injectable(as: ProgressRemoteDataSource)
class ProgressRemoteDataSourceImpl implements ProgressRemoteDataSource {
  static const String _usersCollection = 'users';
  static const String _progressCollection = 'progress';

  CollectionReference<Map<String, dynamic>> _collection(String uid) =>
      FirebaseService.firestore
          .collection(_usersCollection)
          .doc(uid)
          .collection(_progressCollection);

  @override
  Future<ApiResult<List<LessonProgress>>> getProgress(String uid) async {
    if (!FirebaseService.isReady) {
      return const ApiResult.failure(_notConfigured);
    }
    try {
      final snapshot = await _collection(uid).get();
      final progress = snapshot.docs
          .map((doc) => _map(doc.id, doc.data()))
          .toList();
      return ApiResult.success(progress);
    } catch (error) {
      return ApiResult.failure(_error(error));
    }
  }

  @override
  Future<ApiResult<void>> setLessonProgress({
    required String uid,
    required String lessonId,
    required String algorithmId,
    required bool completed,
  }) async {
    if (!FirebaseService.isReady) {
      return const ApiResult.failure(_notConfigured);
    }
    try {
      await _collection(uid).doc(lessonId).set({
        'lessonId': lessonId,
        'algorithmId': algorithmId,
        'completed': completed,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      return const ApiResult.success(null);
    } catch (error) {
      return ApiResult.failure(_error(error));
    }
  }

  LessonProgress _map(String id, Map<String, dynamic> data) {
    final updated = data['updatedAt'];
    return LessonProgress(
      lessonId: data['lessonId'] as String? ?? id,
      algorithmId: data['algorithmId'] as String? ?? '',
      completed: data['completed'] as bool? ?? false,
      updatedAt: updated is Timestamp ? updated.toDate() : null,
    );
  }

  ApiErrorModel _error(Object error) => ApiErrorModel(
    code: 'unknown',
    message: 'Could not update your progress. $error',
  );

  static const ApiErrorModel _notConfigured = ApiErrorModel(
    code: 'not_configured',
    message: 'Firebase is not configured',
  );
}
