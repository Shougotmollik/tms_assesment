import 'package:shared_preferences/shared_preferences.dart';
import 'package:ten_ms_assessment/core/network/api_client.dart';
import 'package:ten_ms_assessment/core/network/api_endpoint.dart';
import 'package:ten_ms_assessment/feature/notices/data/service/mock_notices_adapter.dart';
import 'package:ten_ms_assessment/feature/notices/domain/model/notice.dart';
import 'package:ten_ms_assessment/feature/notices/domain/model/notice_failure.dart';
import 'package:ten_ms_assessment/feature/notices/domain/repository/notices_repository.dart';

const readNoticeIdsKey = 'read_notice_ids';

Set<String> loadReadNoticeIds(SharedPreferences prefs) =>
    (prefs.getStringList(readNoticeIdsKey) ?? const []).toSet();

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl({
    required ApiClient client,
    required MockNoticesAdapter adapter,
    required SharedPreferences prefs,
  })  : _client = client,
        _adapter = adapter,
        _prefs = prefs;

  final ApiClient _client;
  final MockNoticesAdapter _adapter;
  final SharedPreferences _prefs;
  Set<String> _knownIds = {};

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    try {
      final data = await _client.get(
        ApiEndpoint.notices,
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );
      final list = (data['notices'] as List)
          .cast<Map<String, dynamic>>()
          .map(_noticeFromJson)
          .toList()
        ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
      if (!unreadOnly) _knownIds = list.map((n) => n.id).toSet();
      return list;
    } on Object catch (e) {
      throw NoticeFailure(e);
    }
  }

  @override
  Future<void> markRead(String id) async {
    try {
      await _client.post(ApiEndpoint.noticeRead(id));
      await _saveReadIds({..._readIds, id});
    } on Object catch (e) {
      throw NoticeFailure(e);
    }
  }

  @override
  Future<void> markUnread(String id) async {
    try {
      await _client.delete(ApiEndpoint.noticeRead(id));
      await _saveReadIds({..._readIds}..remove(id));
    } on Object catch (e) {
      throw NoticeFailure(e);
    }
  }

  @override
  Future<int> markAllRead() async {
    try {
      final data = await _client.post(ApiEndpoint.readAll);
      await _saveReadIds({..._readIds, ..._knownIds});
      return (data['updated'] as num).toInt();
    } on Object catch (e) {
      throw NoticeFailure(e);
    }
  }

  @override
  void debugFailNext({required bool load}) {
    if (load) {
      _adapter.failNextLoad = true;
    } else {
      _adapter.failNextSave = true;
    }
  }

  Set<String> get _readIds => loadReadNoticeIds(_prefs);

  Future<void> _saveReadIds(Set<String> ids) =>
      _prefs.setStringList(readNoticeIdsKey, ids.toList());
}

Notice _noticeFromJson(Map<String, dynamic> json) => Notice(
      id: json['id'] as String,
      category: NoticeCategory.values.firstWhere(
        (c) => c.name == json['category'],
        orElse: () => NoticeCategory.general,
      ),
      titleEn: json['title_en'] as String,
      titleBn: json['title_bn'] as String,
      bodyEn: json['body_en'] as String,
      bodyBn: json['body_bn'] as String,
      publishedAt: DateTime.parse(json['published_at'] as String),
      isRead: json['is_read'] as bool,
      link: json['link'] as String?,
    );
