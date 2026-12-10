import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ten_ms_assessment/core/router/router.dart';
import 'package:ten_ms_assessment/core/theme/app_theme.dart';
import 'package:ten_ms_assessment/core/theme/theme_mode_provider.dart';

class NoticeApp extends ConsumerWidget {
  const NoticeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return ScreenUtilInit(
      designSize: Size(375, 812),
      minTextAdapt: true,
      enableScaleWH: () => ScreenUtil().screenWidth <= 600,
      builder: (context, _) => MaterialApp.router(
        title: 'app.title'.tr(),
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: themeMode,
        routerConfig: appRouter,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
      ),
    );
  }
}
