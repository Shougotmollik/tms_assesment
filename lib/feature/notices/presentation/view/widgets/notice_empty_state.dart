import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ten_ms_assessment/core/theme/app_theme.dart';
import 'package:ten_ms_assessment/core/widgets/state_view.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/provider/notice_provider.dart';

class NoticeEmptyState extends StatelessWidget {
  const NoticeEmptyState({super.key, required this.state});

  final NoticesState state;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    if (state.notices.isEmpty) {
      return StateView(
        icon: Icons.campaign_outlined,
        title: 'state.empty_title'.tr(),
        body: 'state.empty_body'.tr(),
      );
    }
    if (state.filter == NoticeFilter.unread) {
      return StateView(
        icon: Icons.check_rounded,
        circleColor: t.successContainer,
        iconColor: t.successIcon,
        title: 'state.caught_up_title'.tr(),
        body: 'state.caught_up_body'.tr(),
      );
    }
    return StateView(
      icon: Icons.filter_list_rounded,
      title: 'state.filter_empty_title'.tr(),
      body: 'state.filter_empty_body'.tr(),
    );
  }
}
