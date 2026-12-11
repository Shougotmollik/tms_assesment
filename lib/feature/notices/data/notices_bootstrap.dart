import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ten_ms_assessment/core/network/api_client.dart';
import 'package:ten_ms_assessment/feature/notices/data/repository/notices_repository_impl.dart';
import 'package:ten_ms_assessment/feature/notices/data/service/mock_notices_adapter.dart';
import 'package:ten_ms_assessment/feature/notices/domain/repository/notices_repository.dart';

Future<NoticesRepository> createNoticesRepository() async {
  final prefs = await SharedPreferences.getInstance();

  final data = jsonDecode(
    await rootBundle.loadString('assets/data/notices.json'),
  ) as Map<String, dynamic>;

  // empty state
  final adapter = MockNoticesAdapter(
    seed: (data['notices'] as List).cast<Map<String, dynamic>>(),
    persistedReadIds: loadReadNoticeIds(prefs),
  );

  return NoticesRepositoryImpl(
    client: ApiClient(adapter: adapter),
    adapter: adapter,
    prefs: prefs,
  );
}
