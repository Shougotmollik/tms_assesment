import 'package:go_router/go_router.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/view/notice_detail_view.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/view/notice_view.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const NoticeView()),
    GoRoute(
      path: '/notice/:id',
      builder: (context, state) =>
          NoticeDetailView(noticeId: state.pathParameters['id']!),
    ),
  ],
);
