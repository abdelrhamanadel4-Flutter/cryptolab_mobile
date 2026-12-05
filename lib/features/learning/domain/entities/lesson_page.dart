import 'lesson.dart';

class LessonPage {
  final Lesson lesson;
  final Lesson? previous;
  final Lesson? next;

  const LessonPage({required this.lesson, this.previous, this.next});
}
