import 'package:intl/intl.dart';

extension DateTimeFormatting on DateTime {
  /// e.g. "Mar 7, 2026 · 3:45 PM"
  String get articleTimestamp =>
      DateFormat('MMM d, y · h:mm a').format(toLocal());

  /// e.g. "Mar 7, 2026"
  String get shortDate => DateFormat('MMM d, y').format(toLocal());
}
