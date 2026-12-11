import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ten_ms_assessment/core/theme/app_theme.dart';
import 'package:ten_ms_assessment/feature/notices/domain/model/notice.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/provider/notice_provider.dart';

class NoticeFilterBar extends ConsumerWidget {
  const NoticeFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final s = ref.watch(noticesProvider).valueOrNull;
    if (s == null) return const SizedBox.shrink();
    final unread = s.unreadCount;
    final ctrl = ref.read(noticesProvider.notifier);

    final chips = <Widget>[
      _Chip(
        label: 'filter.all'.tr(),
        selected: s.filter == NoticeFilter.all && s.category == null,
        onTap: ctrl.showAll,
      ),
      _Chip(
        label: '${'filter.unread'.tr()} $unread',
        selected: s.filter == NoticeFilter.unread,
        onTap: ctrl.showUnread,
      ),
      for (final c in NoticeCategory.values)
        _Chip(
          label: 'category.${c.name}'.tr(),
          selected: s.category == c,
          onTap: () => ctrl.toggleCategory(c),
        ),
    ];

    return SizedBox(
      height: 46.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: t.md.w + 4.w,
          vertical: 4.h,
        ),
        itemCount: chips.length,
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemBuilder: (_, i) => Center(child: chips[i]),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? t.solidAccent : t.chipBg,
        clipBehavior: Clip.antiAlias,
        shape: StadiumBorder(
          side: BorderSide(
            color: selected ? t.solidAccent : t.chipBorder,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: Container(
            height: 36.h,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: Text(
              label,
              maxLines: 1,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: selected ? t.onSolidAccent : t.chipText,
                    fontWeight: FontWeight.w600,
                    fontSize: 13.sp,
                    height: 1.2,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
