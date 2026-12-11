import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ten_ms_assessment/core/theme/app_theme.dart';
import 'package:ten_ms_assessment/core/theme/theme_mode_provider.dart';
import 'package:ten_ms_assessment/core/widgets/app_bottom_sheet.dart';

enum SettingsAction { normal, error, empty, failSave }

class SettingsSheet extends ConsumerWidget {
  const SettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final theme = Theme.of(context);
    final isEn = context.locale.languageCode == 'en';
    final mode = ref.watch(themeModeProvider);

    final titleStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w800,
      fontSize: 18.sp,
    );

    void choose(SettingsAction action) => Navigator.pop(context, action);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text('settings.title'.tr(), style: titleStyle)),
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close_rounded, size: 22),
              color: theme.colorScheme.onSurfaceVariant,
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
        SizedBox(height: t.sm.h),
        SheetSectionLabel('settings.appearance'.tr()),
        SizedBox(height: t.sm.h),
        SheetSegmentedControl<ThemeMode>(
          segments: [
            ButtonSegment(
              value: ThemeMode.system,
              label: Text('settings.system'.tr()),
            ),
            ButtonSegment(
              value: ThemeMode.light,
              label: Text('settings.light'.tr()),
            ),
            ButtonSegment(
              value: ThemeMode.dark,
              label: Text('settings.dark'.tr()),
            ),
          ],
          selected: {mode},
          onSelectionChanged: (selection) =>
              ref.read(themeModeProvider.notifier).state = selection.first,
        ),
        SizedBox(height: t.md.h + 4.h),
        SheetSectionLabel('settings.language'.tr()),
        SizedBox(height: t.sm.h),
        SheetSegmentedControl<String>(
          segments: [
            ButtonSegment(
              value: 'en',
              label: Text('settings.english'.tr()),
            ),
            ButtonSegment(
              value: 'bn',
              label: Text('settings.bengali'.tr()),
            ),
          ],
          selected: {isEn ? 'en' : 'bn'},
          onSelectionChanged: (selection) =>
              context.setLocale(Locale(selection.first)),
        ),
        SizedBox(height: t.lg.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            SheetSectionLabel('settings.preview'.tr()),
            SizedBox(width: t.sm.w),
            Expanded(
              child: Text(
                'settings.preview_hint'.tr(),
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 12.sp,
                  color:
                      theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.8),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: t.sm.h + 2.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: [
            SheetActionButton(
              icon: Icons.inbox_outlined,
              label: 'settings.preview_normal'.tr(),
              onPressed: () => choose(SettingsAction.normal),
            ),
            SheetActionButton(
              icon: Icons.warning_amber_rounded,
              label: 'settings.preview_error'.tr(),
              onPressed: () => choose(SettingsAction.error),
            ),
            SheetActionButton(
              icon: Icons.inbox_rounded,
              label: 'settings.preview_empty'.tr(),
              onPressed: () => choose(SettingsAction.empty),
            ),
          ],
        ),
        if (kDebugMode) ...[
          SizedBox(height: t.md.h + 4.h),
          SheetSectionLabel('debug.title'.tr()),
          SizedBox(height: t.sm.h),
          SheetActionButton(
            icon: Icons.save_outlined,
            label: 'debug.fail_save'.tr(),
            onPressed: () => choose(SettingsAction.failSave),
          ),
        ],
      ],
    );
  }
}
