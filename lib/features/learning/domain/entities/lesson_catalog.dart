import 'lesson.dart';
import 'localized_text.dart';

class LessonCatalog {
  final LocalizedText note;
  final List<Lesson> algorithms;

  const LessonCatalog({required this.note, required this.algorithms});

  Lesson? byId(String id) {
    for (final lesson in algorithms) {
      if (lesson.id == id) return lesson;
    }
    return null;
  }

  int indexOf(String id) => algorithms.indexWhere((lesson) => lesson.id == id);
}
