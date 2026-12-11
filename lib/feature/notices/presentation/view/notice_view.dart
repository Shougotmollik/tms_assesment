import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ten_ms_assessment/core/theme/app_theme.dart';
import 'package:ten_ms_assessment/core/widgets/state_view.dart';
import 'package:ten_ms_assessment/feature/notices/domain/model/notice.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/provider/notice_provider.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/view/widgets/notice_app_bar.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/view/widgets/notice_card.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/view/widgets/notice_empty_state.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/view/widgets/notice_filter.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/view/widgets/notice_skeleton.dart';

class NoticeView extends ConsumerWidget {
  const NoticeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AsyncValue<NoticesState>>(noticesProvider, (previous, next) {
      final event = next.valueOrNull?.event;
      if (event == null) return;
      // only new event
      if (identical(event, previous?.valueOrNull?.event)) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(event.messageKey.tr()),
            action: event.action == null
                ? null
                : SnackBarAction(
                    label: (event.actionLabelKey ?? 'retry').tr().toUpperCase(),
                    onPressed: event.action!,
                  ),
          ),
        );
    });

    final async = ref.watch(noticesProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const NoticeAppBar(),
            if (async.hasValue) const NoticeFilterBar(),
            Expanded(
              child: async.when(
                loading: _buildLoading,
                error: (_, __) => _buildError(context, ref),
                data: (state) => _buildData(context, ref, state),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return const NoticeSkeletonList();
  }

  Widget _buildError(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final controller = ref.read(noticesProvider.notifier);

    return _buildScrollable(
      onRefresh: controller.refresh,
      child: StateView(
        icon: Icons.warning_amber_rounded,
        circleColor: cs.errorContainer,
        iconColor: cs.error,
        title: 'state.error_title'.tr(),
        body: 'state.error_body'.tr(),
        actionLabel: 'retry'.tr(),
        onAction: controller.previewNormal,
      ),
    );
  }

  Widget _buildData(
    BuildContext context,
    WidgetRef ref,
    NoticesState state,
  ) {
    final items = state.visibleNotices;
    final controller = ref.read(noticesProvider.notifier);

    if (items.isEmpty) {
      return _buildScrollable(
        onRefresh: controller.refresh,
        child: NoticeEmptyState(state: state),
      );
    }

    final t = context.tokens;
    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          t.md.w,
          10.h,
          t.md.w,
          t.lg.h,
        ),
        itemCount: items.length,
        separatorBuilder: (_, __) => SizedBox(height: 16.h),
        itemBuilder: (_, i) => _buildNoticeItem(
          context: context,
          controller: controller,
          state: state,
          notice: items[i],
        ),
      ),
    );
  }

  Widget _buildNoticeItem({
    required BuildContext context,
    required Notices controller,
    required NoticesState state,
    required Notice notice,
  }) {
    final unread = !notice.isRead;

    // card springs back
    return Dismissible(
      key: ValueKey('swipe_${notice.id}'),
      direction:
          unread ? DismissDirection.startToEnd : DismissDirection.endToStart,
      confirmDismiss: (_) async {
        await controller.swipeSetRead(notice.id, unread);
        return false;
      },
      background: _buildSwipeAction(
        context,
        alignment: unread
            ? AlignmentDirectional.centerStart
            : AlignmentDirectional.centerEnd,
        icon: unread
            ? Icons.mark_email_read_outlined
            : Icons.mark_email_unread_outlined,
        label: unread ? 'swipe.read'.tr() : 'swipe.unread'.tr(),
      ),
      child: NoticeCard(
        key: ValueKey(notice.id),
        notice: notice,
        expanded: state.expandedId == notice.id,
        onTap: () => controller.toggleOpen(notice.id),
      ),
    );
  }

  // swipe background
  Widget _buildSwipeAction(
    BuildContext context, {
    required AlignmentGeometry alignment,
    required IconData icon,
    required String label,
  }) {
    final t = context.tokens;
    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: t.md.w),
      decoration: BoxDecoration(
        color: t.solidAccent,
        borderRadius: BorderRadius.circular(t.radius.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: t.onSolidAccent, size: 24.sp),
          SizedBox(width: t.sm.w),
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: t.onSolidAccent,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                ),
          ),
        ],
      ),
    );
  }

  // always scrollable
  Widget _buildScrollable({
    required Future<void> Function() onRefresh,
    required Widget child,
  }) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: LayoutBuilder(
        builder: (context, c) => ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: c.maxHeight,
              child: Center(child: child),
            ),
          ],
        ),
      ),
    );
  }
}
