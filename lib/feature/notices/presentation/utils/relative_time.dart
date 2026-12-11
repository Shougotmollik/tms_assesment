import 'package:easy_localization/easy_localization.dart';

String relativeTime(DateTime t, {DateTime? now}) {
  final n = now ?? DateTime.now();
  final diff = n.difference(t);
  final dayDiff = DateTime(n.year, n.month, n.day)
      .difference(DateTime(t.year, t.month, t.day))
      .inDays;

  if (diff.inMinutes < 1) return 'time.now'.tr();
  if (diff.inMinutes < 60) {
    return 'time.minutes'.tr(args: ['${diff.inMinutes}']);
  }
  if (diff.inHours < 24 && dayDiff == 0) {
    return 'time.hours'.tr(args: ['${diff.inHours}']);
  }
  if (dayDiff <= 1) return 'time.yesterday'.tr();
  return 'time.days'.tr(args: ['$dayDiff']);
}
