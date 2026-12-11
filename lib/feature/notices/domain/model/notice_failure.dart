// ui error type
class NoticeFailure implements Exception {
  const NoticeFailure([this.cause]);
  final Object? cause;
}
