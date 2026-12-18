import 'package:flutter_test/flutter_test.dart';
import 'package:cryptolab_mobile/core/networking/api_result.dart';
import 'package:cryptolab_mobile/features/learning/data/data_sources/local/lesson_local_data_source.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('lesson catalog contains complete content for all algorithms', () async {
    final result = await LessonLocalDataSourceImpl().getCatalog();
    final catalog = result.when(
      success: (value) => value,
      failure: (error) => fail(error.message),
    );

    expect(catalog.algorithms.map((lesson) => lesson.id), {
      'md5',
      's-des',
      'rsa',
      'diffie-hellman',
      'des',
      'sha-1',
      'dss',
      'pipeline',
    });
    for (final lesson in catalog.algorithms) {
      expect(lesson.steps, isNotEmpty, reason: lesson.id);
      expect(lesson.formulas, isNotEmpty, reason: lesson.id);
      expect(lesson.advantages, isNotEmpty, reason: lesson.id);
      expect(lesson.inputs, isNotEmpty, reason: lesson.id);
      expect(lesson.outputs, isNotEmpty, reason: lesson.id);
    }
    expect(catalog.byId('md5')!.warning.en, contains('cannot be decrypted'));
  });
}
