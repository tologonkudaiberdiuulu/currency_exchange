import 'package:intl/intl.dart';

class Formatters {
  const Formatters._();

  static final NumberFormat _amount = NumberFormat('#,##0.####');
  static final NumberFormat _rate = NumberFormat('#,##0.######');
  static final DateFormat _dateTime = DateFormat('dd MMM yyyy, HH:mm');

  static String amount(double value) => _amount.format(value);

  static String rate(double value) => _rate.format(value);

  static String dateTime(DateTime value) => _dateTime.format(value);

  static String relative(
    DateTime value,
    String Function(String key, [Map<String, Object?>? params]) tr, {
    DateTime? now,
  }) {
    final reference = now ?? DateTime.now();
    final diff = reference.difference(value);

    if (diff.inSeconds < 60) return tr('time.just_now');
    if (diff.inMinutes < 60) {
      return tr('time.minutes_ago', {'count': diff.inMinutes});
    }
    if (diff.inHours < 24) return tr('time.hours_ago', {'count': diff.inHours});
    if (diff.inDays == 1) return tr('time.yesterday');
    if (diff.inDays < 7) return tr('time.days_ago', {'count': diff.inDays});
    return _dateTime.format(value);
  }
}
