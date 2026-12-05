import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/firebase/firebase_service.dart';
import '../../../../../core/networking/api_error_model.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../domain/entities/quiz_attempt.dart';
import 'quiz_remote_data_source.dart';

@Injectable(as: QuizRemoteDataSource)
class QuizRemoteDataSourceImpl implements QuizRemoteDataSource {
  static const _users = 'users';
  static const _results = 'quiz_results';

  CollectionReference<Map<String, dynamic>> _collection(String uid) =>
      FirebaseService.firestore
          .collection(_users)
          .doc(uid)
          .collection(_results);

  @override
  Future<ApiResult<QuizAttempt>> saveAttempt({
    required String uid,
    required QuizAttempt attempt,
  }) async {
    if (!FirebaseService.isReady) {
      return const ApiResult.failure(_notConfigured);
    }
    try {
      final document = _collection(uid).doc();
      await document.set({
        'quizId': attempt.quizId,
        'algorithmId': attempt.algorithmId,
        'score': attempt.score,
        'total': attempt.total,
        'selectedAnswers': attempt.selectedAnswers,
        'correctAnswers': attempt.correctAnswers,
        'completedAt': FieldValue.serverTimestamp(),
      });
      return ApiResult.success(attempt.withId(document.id));
    } catch (error) {
      return ApiResult.failure(_error(error));
    }
  }

  @override
  Future<ApiResult<List<QuizAttempt>>> getHistory(String uid) async {
    if (!FirebaseService.isReady) {
      return const ApiResult.failure(_notConfigured);
    }
    try {
      final snapshot = await _collection(
        uid,
      ).orderBy('completedAt', descending: true).limit(50).get();
      return ApiResult.success(
        snapshot.docs.map((doc) => _map(doc.id, doc.data())).toList(),
      );
    } catch (error) {
      return ApiResult.failure(_error(error));
    }
  }

  QuizAttempt _map(String id, Map<String, dynamic> data) {
    final timestamp = data['completedAt'];
    final selected = data['selectedAnswers'] as List<dynamic>? ?? const [];
    final correct = data['correctAnswers'] as List<dynamic>? ?? const [];
    return QuizAttempt(
      id: id,
      quizId: data['quizId'] as String? ?? '',
      algorithmId: data['algorithmId'] as String? ?? '',
      score: data['score'] as int? ?? 0,
      total: data['total'] as int? ?? 0,
      selectedAnswers: selected.map((value) => value as int?).toList(),
      correctAnswers: correct.whereType<int>().toList(),
      completedAt: timestamp is Timestamp
          ? timestamp.toDate()
          : DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  ApiErrorModel _error(Object error) =>
      ApiErrorModel(code: 'firestore', message: error.toString());

  static const _notConfigured = ApiErrorModel(
    code: 'not_configured',
    message: 'Firebase is not configured',
  );
}
