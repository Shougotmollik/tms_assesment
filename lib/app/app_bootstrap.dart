import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ten_ms_assessment/app/app.dart';
import 'package:ten_ms_assessment/feature/notices/data/notices_bootstrap.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/provider/notice_provider.dart';

// composition root
Future<Widget> bootstrapApp() async {
  await EasyLocalization.ensureInitialized();
  final repository = await createNoticesRepository();

  return EasyLocalization(
    supportedLocales: const [Locale('en'), Locale('bn')],
    path: 'assets/translations',
    fallbackLocale: const Locale('en'),
    child: ProviderScope(
      overrides: [
        noticesProvider.overrideWith(() => Notices(repository)),
      ],
      child: const NoticeApp(),
    ),
  );
}
