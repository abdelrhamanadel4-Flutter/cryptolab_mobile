import 'package:cryptolab_mobile/features/progress/domain/entities/lesson_progress.dart';
import 'package:cryptolab_mobile/features/progress/presentation/cubit/progress_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProgressState', () {
    const state = ProgressState(
      status: ProgressStatus.ready,
      byLessonId: {
        'md5': LessonProgress(
          lessonId: 'md5',
          algorithmId: 'md5',
          completed: true,
        ),
        'rsa': LessonProgress(
          lessonId: 'rsa',
          algorithmId: 'rsa',
          completed: false,
        ),
      },
    );

    test('counts completed lessons and derives bounded overall progress', () {
      expect(state.completedCount, 1);
      expect(state.ratio(4), .25);
      expect(state.ratio(0), 0);
      expect(state.isCompleted('md5'), isTrue);
      expect(state.isCompleted('rsa'), isFalse);
    });

    test('lists only algorithms with completed lessons', () {
      expect(state.completedAlgorithmIds, {'md5'});
    });
  });
}
