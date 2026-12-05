import 'package:intl/intl.dart';

class AppFormatters {
  AppFormatters._();

  static String relativeTime(DateTime? date, {String locale = 'en'}) {
    if (date == null) return '';
    final now = DateTime.now();
    final diff = now.difference(date.toLocal());
    if (diff.inSeconds < 45) {
      return locale == 'ar' ? 'الآن' : 'just now';
    }
    if (diff.inMinutes < 60) {
      final m = diff.inMinutes;
      return locale == 'ar' ? 'منذ $m د' : '${m}m ago';
    }
    if (diff.inHours < 24) {
      final h = diff.inHours;
      return locale == 'ar' ? 'منذ $h س' : '${h}h ago';
    }
    if (diff.inDays < 7) {
      final d = diff.inDays;
      return locale == 'ar' ? 'منذ $d ي' : '${d}d ago';
    }
    return DateFormat.yMMMd(locale).format(date.toLocal());
  }

  static String date(DateTime? date, {String locale = 'en'}) {
    if (date == null) return '';
    return DateFormat.yMMMd(locale).format(date.toLocal());
  }

  static String dateTime(DateTime? date, {String locale = 'en'}) {
    if (date == null) return '';
    return DateFormat.yMMMd(locale).add_jm().format(date.toLocal());
  }

  static String initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }

  static String score(int score, int total) {
    if (total <= 0) return '0%';
    return '${((score / total) * 100).round()}%';
  }
}
