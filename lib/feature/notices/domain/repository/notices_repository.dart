import 'package:ten_ms_assessment/feature/notices/domain/model/notice.dart';

abstract interface class NoticesRepository {
  // throws on failure
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  Future<void> markRead(String id);

  // undo mark read
  Future<void> markUnread(String id);

  // updated count
  Future<int> markAllRead();

  // fail next request
  void debugFailNext({required bool load});
}
