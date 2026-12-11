import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ten_ms_assessment/feature/notices/domain/model/notice.dart';
import 'package:ten_ms_assessment/feature/notices/domain/model/notice_failure.dart';
import 'package:ten_ms_assessment/feature/notices/domain/repository/notices_repository.dart';

part 'notice_provider.freezed.dart';
part 'notice_provider.g.dart';

// state

enum NoticeFilter { all, unread }

// snackbar message
class UiEvent {
  const UiEvent({
    required this.messageKey,
    this.actionLabelKey,
    this.action,
  });

  final String messageKey;
  final String? actionLabelKey;
  final Future<void> Function()? action;
}

@freezed
abstract class NoticesState with _$NoticesState {
  const NoticesState._();

  const factory NoticesState({
    // all notices
    @Default(<Notice>[]) List<Notice> notices,

    // selected filter
    @Default(NoticeFilter.all) NoticeFilter filter,

    // selected category
    NoticeCategory? category,

    // open notice
    String? expandedId,

    // saving ids
    @Default(<String>{}) Set<String> pendingIds,

    // marking all
    @Default(false) bool markingAll,

    // snackbar event
    UiEvent? event,
  }) = _NoticesState;

  // unread count
  int get unreadCount => notices.where((n) => !n.isRead).length;

  // filtered notices
  List<Notice> get visibleNotices => notices.where((n) {
        final categoryOk = category == null || n.category == category;
        // keep open notice visible
        final readOk =
            filter == NoticeFilter.all || !n.isRead || n.id == expandedId;
        return categoryOk && readOk;
      }).toList();
}

// Alternate UI state requested from the settings sheet.
enum _Preview { none, error, empty }

// provider
@Riverpod(keepAlive: true)
class Notices extends _$Notices {
  Notices([this._repository]);

  final NoticesRepository? _repository;

  // settings panel states
  _Preview _preview = _Preview.none;

  NoticesRepository get _repo =>
      _repository ??
      (throw StateError(
        'Override noticesProvider with Notices(repository).',
      ));

  @override
  Future<NoticesState> build() async {
    final preview = _preview;
    _preview = _Preview.none;

    switch (preview) {
      case _Preview.error:
        throw const NoticeFailure('preview error');
      case _Preview.empty:
        return const NoticesState();
      case _Preview.none:
        final list = await _repo.fetchNotices();
        return NoticesState(notices: list);
    }
  }

  // filters
  void showAll() => _update((s) => s.copyWith(
        filter: NoticeFilter.all,
        category: null,
      ));

  void showUnread() => _update((s) => s.copyWith(filter: NoticeFilter.unread));

  void toggleCategory(NoticeCategory c) => _update(
        (s) => s.copyWith(category: s.category == c ? null : c),
      );

  // refresh
  Future<void> refresh() async {
    if (state.valueOrNull == null) {
      ref.invalidateSelf();
      return;
    }
    try {
      final list = await _repo.fetchNotices();
      _update((s) => s.copyWith(notices: list));
    } on NoticeFailure {
      // Keep what is on screen and just report the failure.
      _emit('snackbar.refresh_failed');
    }
  }

  // debug hooks
  void debugFailNextLoad() {
    _repo.debugFailNext(load: true);
    ref.invalidateSelf();
  }

  void debugFailNextSave() => _repo.debugFailNext(load: false);

  // previews from the settings sheet
  void previewNormal() => _showPreview(_Preview.none);
  void previewError() => _showPreview(_Preview.error);
  void previewEmpty() => _showPreview(_Preview.empty);

  void _showPreview(_Preview preview) {
    _preview = preview;
    ref.invalidateSelf();
  }

  // open + mark read
  Future<void> toggleOpen(String id) async {
    final s = state.valueOrNull;
    if (s == null) return;

    final wasOpen = s.expandedId == id;
    _update((s) => s.copyWith(expandedId: wasOpen ? null : id));
    if (wasOpen) return;

    final notice = _find(s, id);
    if (notice != null && !notice.isRead) {
      await setRead(id, true);
    }
  }

  // optimistic read toggle
  Future<bool> setRead(String id, bool read) async {
    final s = state.valueOrNull;
    if (s == null || s.pendingIds.contains(id)) return false;

    final notice = _find(s, id);
    if (notice == null || notice.isRead == read) return false;

    _update((s) => s.copyWith(
          notices: _withRead(s.notices, {id}, read),
          pendingIds: {...s.pendingIds, id},
        ));
    try {
      await (read ? _repo.markRead(id) : _repo.markUnread(id));
      return true;
    } on NoticeFailure {
      _update((s) => s.copyWith(notices: _withRead(s.notices, {id}, !read)));
      _emitMarkFailed(() => setRead(id, read));
      return false;
    } finally {
      _update((s) => s.copyWith(pendingIds: {...s.pendingIds}..remove(id)));
    }
  }

  // swipe to remove + undo
  void removeNotice(String id) {
    final s = state.valueOrNull;
    if (s == null) return;

    final index = s.notices.indexWhere((n) => n.id == id);
    if (index == -1) return;

    final removed = s.notices[index];
    _update((s) => s.copyWith(
          notices: [...s.notices]..removeAt(index),
          expandedId: s.expandedId == id ? null : s.expandedId,
        ));

    _emit(
      'snackbar.removed',
      actionLabelKey: 'undo',
      action: () async => _restoreNotice(removed, index),
    );
  }

  // put a swiped-away notice back where it was
  void _restoreNotice(Notice notice, int index) {
    final s = state.valueOrNull;
    if (s == null || _find(s, notice.id) != null) return;

    final notices = [...s.notices];
    notices.insert(index.clamp(0, notices.length), notice);
    _update((s) => s.copyWith(notices: notices));
  }

  // mark all read
  Future<void> markAllRead() async {
    final s = state.valueOrNull;
    if (s == null || s.markingAll) return;

    final ids = s.notices.where((n) => !n.isRead).map((n) => n.id).toSet();
    if (ids.isEmpty) return;

    _update((s) => s.copyWith(
          notices: _withRead(s.notices, ids, true),
          markingAll: true,
        ));
    final save = _repo.markAllRead();

    // save fails, because Retry below takes over that case.
    _emit(
      'snackbar.marked_all',
      actionLabelKey: 'undo',
      action: () async {
        try {
          await save;
        } on NoticeFailure {
          return;
        }
        await _undoMarkAll(ids);
      },
    );

    try {
      await save;
    } on NoticeFailure {
      _update((s) => s.copyWith(notices: _withRead(s.notices, ids, false)));
      _emitMarkFailed(markAllRead);
    } finally {
      _update((s) => s.copyWith(markingAll: false));
    }
  }

  // undo mark all
  Future<void> _undoMarkAll(Set<String> ids) async {
    if (state.valueOrNull == null) return;

    _update((s) => s.copyWith(notices: _withRead(s.notices, ids, false)));
    try {
      // Undo all writes in parallel so N notices cost one delay, not N.
      await Future.wait([for (final id in ids) _repo.markUnread(id)]);
    } on NoticeFailure {
      _update((s) => s.copyWith(notices: _withRead(s.notices, ids, true)));
      _emitMarkFailed(() => _undoMarkAll(ids));
    }
  }

  // helpers
  Notice? _find(NoticesState s, String id) =>
      s.notices.where((n) => n.id == id).firstOrNull;

  List<Notice> _withRead(List<Notice> list, Set<String> ids, bool read) => [
        for (final n in list) ids.contains(n.id) ? n.copyWith(isRead: read) : n,
      ];

  void _update(NoticesState Function(NoticesState) f) {
    final s = state.valueOrNull;
    if (s != null) state = AsyncData(f(s));
  }

  void _emit(
    String messageKey, {
    String? actionLabelKey,
    Future<void> Function()? action,
  }) {
    _update((s) => s.copyWith(
          event: UiEvent(
            messageKey: messageKey,
            actionLabelKey: actionLabelKey,
            action: action,
          ),
        ));
  }

  void _emitMarkFailed(Future<void> Function() retry) =>
      _emit('snackbar.mark_failed', actionLabelKey: 'retry', action: retry);
}
