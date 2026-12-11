import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:ten_ms_assessment/core/constants/app_config.dart';
import 'package:ten_ms_assessment/core/network/api_endpoint.dart';

// fake server
class MockNoticesAdapter implements HttpClientAdapter {
  MockNoticesAdapter({
    required List<Map<String, dynamic>> seed,
    required Set<String> persistedReadIds,
  }) : _items = seed.map((e) => Map<String, dynamic>.from(e)).toList() {
    final now = DateTime.now();
    for (final item in _items) {
      // real timestamp
      item['published_at'] = now
          .subtract(Duration(minutes: item['minutes_ago'] as int))
          .toIso8601String();

      if (persistedReadIds.contains(item['id'])) item['is_read'] = true;
    }
  }

  final List<Map<String, dynamic>> _items;
  bool failNextLoad = false;
  bool failNextSave = false;

  // Only the first GET pays the long skeleton delay. Reloads (Retry, refresh,
  // the "Normal" preview) use a short delay so they feel responsive.
  bool _hasLoaded = false;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final method = options.method.toUpperCase();
    final isGet = method == 'GET';

    final firstLoad = isGet && !_hasLoaded;
    if (isGet) _hasLoaded = true;
    await Future<void>.delayed(
      isGet
          ? (firstLoad ? AppConfig.loadDelay : AppConfig.reloadDelay)
          : AppConfig.saveDelay,
    );
    _failIfRequested(isGet, options);

    final path = options.uri.path;

    if (isGet && path == ApiEndpoint.notices) return _getNotices(options);
    if (!isGet && path == ApiEndpoint.readAll) return _markAllRead();

    final match = ApiEndpoint.noticeReadPattern.firstMatch(path);
    if (match != null && (method == 'POST' || method == 'DELETE')) {
      return _setRead(match.group(1)!, read: method == 'POST');
    }

    return _json({'error': 'not_found'}, status: 404);
  }

  ResponseBody _getNotices(RequestOptions options) {
    final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
    final notices = _items.where((e) => !unreadOnly || e['is_read'] == false);

    return _json({
      'server_time': DateTime.now().toIso8601String(),
      'notices': notices.toList(),
    });
  }

  ResponseBody _markAllRead() {
    final unread = _items.where((e) => e['is_read'] == false).toList();
    for (final item in unread) {
      item['is_read'] = true;
    }
    return _json({'updated': unread.length});
  }

  ResponseBody _setRead(String id, {required bool read}) {
    final item = _items.where((e) => e['id'] == id).firstOrNull;
    if (item == null) return _json({'error': 'not_found'}, status: 404);

    item['is_read'] = read;
    return _json({'id': id, 'is_read': read});
  }

  void _failIfRequested(bool isGet, RequestOptions options) {
    if (!(isGet ? failNextLoad : failNextSave)) return;

    if (isGet) {
      failNextLoad = false;
    } else {
      failNextSave = false;
    }

    throw DioException.connectionError(
      requestOptions: options,
      reason: 'Simulated failure',
    );
  }

  ResponseBody _json(Object body, {int status = 200}) {
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType]
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
