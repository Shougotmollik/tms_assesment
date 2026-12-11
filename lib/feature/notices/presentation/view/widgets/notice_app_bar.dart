import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ten_ms_assessment/core/theme/app_theme.dart';
import 'package:ten_ms_assessment/core/widgets/app_bottom_sheet.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/provider/notice_provider.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/view/widgets/settings_sheet.dart';

class NoticeAppBar extends ConsumerWidget {
  const NoticeAppBar({super.key});

  static const settingsButtonKey = ValueKey('settings_button');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final unread = ref.watch(noticesProvider).valueOrNull?.unreadCount ?? 0;
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(t.md.w + 4.w, t.sm.h + 2.h, 8.w, 0),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onLongPress: () => _showSettings(context, ref),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      'app.title'.tr(),
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 25.sp,
                        height: 1.2,
                        letterSpacing: -0.4,
                      ),
                    ),
                  ),
                  if (unread > 0) ...[
                    SizedBox(width: t.sm.w + 2.w),
                    Semantics(
                      label: 'a11y.unread_count'.tr(args: ['$unread']),
                      child: Container(
                        constraints: BoxConstraints(minWidth: 22.r),
                        height: 22.r,
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        decoration: BoxDecoration(
                          color: t.badge,
                          borderRadius: BorderRadius.circular(99.r),
                        ),
                        child: Text(
                          '$unread',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: t.onBadge,
                            fontWeight: FontWeight.w800,
                            fontSize: 12.sp,
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: t.primaryText,
              disabledForegroundColor: t.primaryText.withValues(alpha: 0.4),
              minimumSize: Size(0, 40.h),
              padding: EdgeInsets.symmetric(horizontal: t.sm.w),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
            onPressed: unread == 0
                ? null
                : ref.read(noticesProvider.notifier).markAllRead,
            child: Text(
              'mark_all_read'.tr(),
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 13.5.sp,
              ),
            ),
          ),
          SizedBox(width: 4.w),
          IconButton(
            key: settingsButtonKey,
            tooltip: 'settings.title'.tr(),
            onPressed: () => _showSettings(context, ref),
            icon: Icon(Icons.tune_rounded, size: 20.sp),
            color: t.chipText,
            style: IconButton.styleFrom(
              backgroundColor: t.chipBg,
              side: BorderSide(color: t.chipBorder),
              minimumSize: Size(38.r, 38.r),
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showSettings(BuildContext context, WidgetRef ref) async {
    final action = await showAppBottomSheet<SettingsAction>(
      context: context,
      builder: (_) => const SettingsSheet(),
    );
    if (action == null || !context.mounted) return;

    final controller = ref.read(noticesProvider.notifier);
    switch (action) {
      case SettingsAction.normal:
        controller.previewNormal();
      case SettingsAction.error:
        controller.previewError();
      case SettingsAction.empty:
        controller.previewEmpty();
      case SettingsAction.failSave:
        controller.debugFailNextSave();
    }
  }
}
