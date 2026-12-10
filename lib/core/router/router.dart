import 'package:go_router/go_router.dart';
import 'package:ten_ms_assessment/feature/notices/presentation/view/notice_view.dart';

// one route
final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const NoticeView()),
  ],
);
