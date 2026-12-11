import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ten_ms_assessment/core/theme/app_theme.dart';
import 'package:ten_ms_assessment/feature/notices/domain/model/notice.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/utils/category_icon.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/utils/relative_time.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.onTap,
  });

  final Notice notice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final cs = Theme.of(context).colorScheme;
    final lang = context.locale.languageCode;
    final unread = !notice.isRead;

    final titleColor =
        unread ? cs.onSurface : cs.onSurface.withValues(alpha: 0.82);
    final metaColor =
        unread ? cs.onSurfaceVariant : cs.onSurface.withValues(alpha: 0.68);

    return Semantics(
      button: true,
      child: Material(
        color: unread ? t.unreadSurface : t.readSurface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: BorderSide(
              color:
                  unread ? t.unreadAccent.withValues(alpha: 0.22) : t.border),
        ),
        child: InkWell(
          onTap: onTap,
          child: Stack(
            children: [
              if (unread)
                PositionedDirectional(
                  start: 8.w,
                  top: 12.h,
                  bottom: 12.h,
                  child: Container(
                    key: ValueKey('unread_bar_${notice.id}'),
                    width: 4.w,
                    decoration: BoxDecoration(
                      color: t.unreadAccent,
                      borderRadius: BorderRadius.circular(99.r),
                    ),
                  ),
                ),
              Padding(
                padding: EdgeInsetsDirectional.only(
                  start: 22.w,
                  end: 12.w,
                  top: 18.h,
                  bottom: 18.h,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCategoryTile(context),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTitleRow(
                            context: context,
                            lang: lang,
                            unread: unread,
                            titleColor: titleColor,
                            metaColor: metaColor,
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            '${relativeTime(notice.publishedAt)} · '
                            '${'category.${notice.category.name}'.tr()}',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: metaColor,
                                      fontSize: 12.sp,
                                    ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitleRow({
    required BuildContext context,
    required String lang,
    required bool unread,
    required Color titleColor,
    required Color metaColor,
  }) {
    final t = context.tokens;
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            notice.title(lang),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            // announce state
            semanticsLabel:
                '${unread ? 'a11y.unread'.tr() : 'a11y.read'.tr()}. ${notice.title(lang)}',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: unread ? FontWeight.w700 : FontWeight.w500,
              color: titleColor,
              fontSize: 14.sp,
              height: 1.35,
            ),
          ),
        ),
        if (unread) ...[
          SizedBox(width: t.xs.w),
          _NewPill(),
        ],
        SizedBox(width: 2.w),
        Icon(
          Icons.chevron_right_rounded,
          color: metaColor.withValues(alpha: 0.55),
          size: 18.sp,
        ),
      ],
    );
  }

  Widget _buildCategoryTile(BuildContext context) {
    final t = context.tokens;
    final cs = Theme.of(context).colorScheme;
    final (container, icon) = switch (notice.category) {
      NoticeCategory.exams => (cs.primaryContainer, cs.primary),
      NoticeCategory.classes => (t.classesContainer, t.classesIcon),
      NoticeCategory.general => (t.generalContainer, t.generalIcon),
    };

    return Container(
      width: 40.w,
      height: 40.h,
      decoration: BoxDecoration(
        color: container,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Icon(
        categoryIcon(notice.category),
        color: icon,
        size: 22.sp,
      ),
    );
  }
}

class _NewPill extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: t.newPillBg,
        borderRadius: BorderRadius.circular(99.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 4.5.sp, color: t.newPillFg),
          SizedBox(width: 3.w),
          Text(
            'new'.tr(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: t.newPillFg,
                  fontWeight: FontWeight.w800,
                  fontSize: 10.5.sp,
                  height: 1.1,
                ),
          ),
        ],
      ),
    );
  }
}
