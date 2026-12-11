// api routes
abstract final class ApiEndpoint {
  static const baseUrl = 'https://api.notice101.mock';

  static const notices = '/notices';
  static const readAll = '/notices/read-all';

  // read route
  static String noticeRead(String id) => '$notices/$id/read';

  // read matcher
  static final noticeReadPattern = RegExp(r'^/notices/([^/]+)/read$');
}
