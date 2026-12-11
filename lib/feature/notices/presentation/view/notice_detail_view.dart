import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ten_ms_assessment/core/theme/app_theme.dart';
import 'package:ten_ms_assessment/core/widgets/state_view.dart';
import 'package:ten_ms_assessment/feature/notices/domain/model/notice.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/provider/notice_provider.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/utils/category_icon.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/utils/relative_time.dart';
import 'package:url_launcher/url_launcher.dart';

class NoticeDetailView extends ConsumerStatefulWidget {
  const NoticeDetailView({super.key, required this.noticeId});

  final String noticeId;

  @override
  ConsumerState<NoticeDetailView> createState() => _NoticeDetailViewState();
}

class _NoticeDetailViewState extends ConsumerState<NoticeDetailView> {
  @override
  void initState() {
    super.initState();
    // Opening the details marks the notice as read.
    WidgetsBinding.instance.addPostFrameCallback((_) => _markRead());
  }

  Future<void> _markRead() async {
    final notice = _findNotice(ref.read(noticesProvider).valueOrNull);
    if (notice == null || notice.isRead) return;
    await ref.read(noticesProvider.notifier).setRead(notice.id, true);
  }

  Notice? _findNotice(NoticesState? state) =>
      state?.notices.where((n) => n.id == widget.noticeId).firstOrNull;

  @override
  Widget build(BuildContext context) {
    // Also handle the case where notices finish loading after this page opens
    // (for example, when the details route is opened directly).
    ref.listen<AsyncValue<NoticesState>>(noticesProvider, (_, next) {
      final notice = _findNotice(next.valueOrNull);
      if (notice != null && !notice.isRead) _markRead();
    });

    final async = ref.watch(noticesProvider);
    final notice = _findNotice(async.valueOrNull);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            Expanded(
              child: async.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator.adaptive()),
                error: (_, __) => _buildError(context),
                data: (_) => notice == null
                    ? _buildNotFound(context)
                    : _buildContent(context, notice),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    final t = context.tokens;
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(t.sm.w, t.sm.h, t.md.w, 0),
      child: Row(
        children: [
          IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: () => context.canPop() ? context.pop() : context.go('/'),
            icon: Icon(Icons.arrow_back_rounded, size: 20.sp),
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
          SizedBox(width: t.sm.w + 2.w),
          Expanded(
            child: Text(
              'detail.title'.tr(),
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: 16.sp,
                letterSpacing: -0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, Notice notice) {
    final t = context.tokens;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final lang = context.locale.languageCode;

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(t.md.w, t.lg.h, t.md.w, t.lg.h + 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCategoryChip(context, notice.category),
          SizedBox(height: t.lg.h),
          Text(
            notice.title(lang),
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: 22.sp,
              height: 1.3,
              letterSpacing: -0.3,
              color: cs.onSurface,
            ),
          ),
          SizedBox(height: t.sm.h + 2.h),
          Text(
            '${relativeTime(notice.publishedAt)} · '
            '${'category.${notice.category.name}'.tr()}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: cs.onSurfaceVariant,
              fontSize: 12.sp,
            ),
          ),
          SizedBox(height: t.lg.h),
          Divider(height: 1, thickness: 1, color: t.border),
          SizedBox(height: t.lg.h),
          Text(
            notice.body(lang),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: cs.onSurface.withValues(alpha: 0.88),
              fontSize: 15.sp,
              height: 1.7,
            ),
          ),
          if (notice.link != null) ...[
            SizedBox(height: t.lg.h + 4.h),
            _buildAttachment(context, notice.link!),
            SizedBox(height: t.md.h),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => _openLink(context, notice.link!),
                icon: Icon(Icons.open_in_new_rounded, size: 18.sp),
                label: Text('detail.open_link'.tr()),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCategoryChip(BuildContext context, NoticeCategory category) {
    final t = context.tokens;
    final cs = Theme.of(context).colorScheme;
    final (background, foreground) = switch (category) {
      NoticeCategory.exams => (cs.primaryContainer, cs.primary),
      NoticeCategory.classes => (t.classesContainer, t.classesIcon),
      NoticeCategory.general => (t.generalContainer, t.generalIcon),
    };

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(99.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(categoryIcon(category), size: 16.sp, color: foreground),
          SizedBox(width: 6.w),
          Text(
            'category.${category.name}'.tr(),
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5.sp,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttachment(BuildContext context, String link) {
    final t = context.tokens;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(t.md.w),
      decoration: BoxDecoration(
        color: t.readSurface,
        borderRadius: BorderRadius.circular(t.radius.r),
        border: Border.all(color: t.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: cs.primaryContainer,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.link_rounded,
              size: 20.sp,
              color: cs.primary,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'detail.link_title'.tr(),
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  link,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: t.chipText,
                    fontSize: 11.5.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openLink(BuildContext context, String link) async {
    final uri = Uri.tryParse(link);
    if (uri == null) return;

    var opened = false;
    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Object {
      opened = false;
    }
    if (opened || !context.mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('detail.link_failed'.tr())),
      );
  }

  Widget _buildNotFound(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Center(
      child: StateView(
        icon: Icons.search_off_rounded,
        circleColor: cs.primaryContainer,
        iconColor: cs.primary,
        title: 'detail.not_found_title'.tr(),
        body: 'detail.not_found_body'.tr(),
        actionLabel: 'detail.back'.tr(),
        onAction: () => context.canPop() ? context.pop() : context.go('/'),
      ),
    );
  }

  Widget _buildError(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Center(
      child: StateView(
        icon: Icons.warning_amber_rounded,
        circleColor: cs.errorContainer,
        iconColor: cs.error,
        title: 'state.error_title'.tr(),
        body: 'state.error_body'.tr(),
        actionLabel: 'retry'.tr(),
        onAction: ref.read(noticesProvider.notifier).refresh,
      ),
    );
  }
}
