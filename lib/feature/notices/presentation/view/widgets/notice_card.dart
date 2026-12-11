import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ten_ms_assessment/core/theme/app_theme.dart';
import 'package:ten_ms_assessment/feature/notices/domain/model/notice.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/utils/relative_time.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.expanded,
    required this.onTap,
  });

  final Notice notice;
  final bool expanded;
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
      expanded: expanded,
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
                          _buildExpanded(context, lang),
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
        AnimatedRotation(
          turns: expanded ? 0.25 : 0,
          duration: const Duration(milliseconds: 200),
          child: Icon(
            Icons.chevron_right_rounded,
            color: metaColor.withValues(alpha: 0.55),
            size: 18.sp,
          ),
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
        _iconFor(notice.category),
        color: icon,
        size: 22.sp,
      ),
    );
  }

  Widget _buildExpanded(BuildContext context, String lang) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      alignment: Alignment.topLeft,
      child: expanded
          ? Padding(
              padding: EdgeInsets.only(top: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      notice.body(lang),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: cs.onSurface.withValues(alpha: 0.85),
                        height: 1.5,
                        fontSize: 13.5.sp,
                      ),
                    ),
                  ),
                  if (notice.link != null) _buildAttachment(context),
                ],
              ),
            )
          : const SizedBox(width: double.infinity),
    );
  }

  Widget _buildAttachment(BuildContext context) {
    final t = context.tokens;
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(99.r),
          border: Border.all(color: t.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.attach_file_rounded, size: 16.sp, color: t.primaryText),
            SizedBox(width: 6.w),
            Text(
              'attachment'.tr(),
              style: theme.textTheme.labelLarge?.copyWith(
                color: t.primaryText,
                fontWeight: FontWeight.w600,
                fontSize: 12.5.sp,
              ),
            ),
          ],
        ),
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

IconData _iconFor(NoticeCategory c) => switch (c) {
      NoticeCategory.exams => Icons.school_outlined,
      NoticeCategory.classes => Icons.article_outlined,
      NoticeCategory.general => Icons.campaign_outlined,
    };
