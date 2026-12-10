import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ten_ms_assessment/app/app.dart';

// composition root
Future<Widget> bootstrapApp() async {
  await EasyLocalization.ensureInitialized();

  return EasyLocalization(
    supportedLocales: const [Locale('en'), Locale('bn')],
    path: 'assets/translations',
    fallbackLocale: const Locale('en'),
    child: ProviderScope(
      child: const NoticeApp(),
    ),
  );
}
