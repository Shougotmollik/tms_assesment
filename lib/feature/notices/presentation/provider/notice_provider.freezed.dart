// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$NoticesState {
  /// Every notice, newest first, before any filter is applied.
  List<Notice> get notices => throw _privateConstructorUsedError;

  /// The "All" / "Unread" chip that is selected.
  NoticeFilter get filter => throw _privateConstructorUsedError;

  /// The selected category chip, or null when no category is selected.
  NoticeCategory? get category => throw _privateConstructorUsedError;

  /// The notice currently open in place, or null when all are collapsed.
  String? get expandedId => throw _privateConstructorUsedError;

  /// IDs whose read state is being saved right now. Used to ignore a second
  /// tap on the same card while its first save is still in flight.
  Set<String> get pendingIds => throw _privateConstructorUsedError;

  /// True while the bulk "mark all read" request is running, so a second
  /// tap cannot start a duplicate request.
  bool get markingAll => throw _privateConstructorUsedError;

  /// The latest snackbar message. The view listens for it and clears it by
  /// simply receiving a new event; it is not long-lived UI state.
  UiEvent? get event => throw _privateConstructorUsedError;

  /// Create a copy of NoticesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NoticesStateCopyWith<NoticesState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NoticesStateCopyWith<$Res> {
  factory $NoticesStateCopyWith(
          NoticesState value, $Res Function(NoticesState) then) =
      _$NoticesStateCopyWithImpl<$Res, NoticesState>;
  @useResult
  $Res call(
      {List<Notice> notices,
      NoticeFilter filter,
      NoticeCategory? category,
      String? expandedId,
      Set<String> pendingIds,
      bool markingAll,
      UiEvent? event});
}

/// @nodoc
class _$NoticesStateCopyWithImpl<$Res, $Val extends NoticesState>
    implements $NoticesStateCopyWith<$Res> {
  _$NoticesStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NoticesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notices = null,
    Object? filter = null,
    Object? category = freezed,
    Object? expandedId = freezed,
    Object? pendingIds = null,
    Object? markingAll = null,
    Object? event = freezed,
  }) {
    return _then(_value.copyWith(
      notices: null == notices
          ? _value.notices
          : notices // ignore: cast_nullable_to_non_nullable
              as List<Notice>,
      filter: null == filter
          ? _value.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as NoticeFilter,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as NoticeCategory?,
      expandedId: freezed == expandedId
          ? _value.expandedId
          : expandedId // ignore: cast_nullable_to_non_nullable
              as String?,
      pendingIds: null == pendingIds
          ? _value.pendingIds
          : pendingIds // ignore: cast_nullable_to_non_nullable
              as Set<String>,
      markingAll: null == markingAll
          ? _value.markingAll
          : markingAll // ignore: cast_nullable_to_non_nullable
              as bool,
      event: freezed == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as UiEvent?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NoticesStateImplCopyWith<$Res>
    implements $NoticesStateCopyWith<$Res> {
  factory _$$NoticesStateImplCopyWith(
          _$NoticesStateImpl value, $Res Function(_$NoticesStateImpl) then) =
      __$$NoticesStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<Notice> notices,
      NoticeFilter filter,
      NoticeCategory? category,
      String? expandedId,
      Set<String> pendingIds,
      bool markingAll,
      UiEvent? event});
}

/// @nodoc
class __$$NoticesStateImplCopyWithImpl<$Res>
    extends _$NoticesStateCopyWithImpl<$Res, _$NoticesStateImpl>
    implements _$$NoticesStateImplCopyWith<$Res> {
  __$$NoticesStateImplCopyWithImpl(
      _$NoticesStateImpl _value, $Res Function(_$NoticesStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of NoticesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notices = null,
    Object? filter = null,
    Object? category = freezed,
    Object? expandedId = freezed,
    Object? pendingIds = null,
    Object? markingAll = null,
    Object? event = freezed,
  }) {
    return _then(_$NoticesStateImpl(
      notices: null == notices
          ? _value._notices
          : notices // ignore: cast_nullable_to_non_nullable
              as List<Notice>,
      filter: null == filter
          ? _value.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as NoticeFilter,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as NoticeCategory?,
      expandedId: freezed == expandedId
          ? _value.expandedId
          : expandedId // ignore: cast_nullable_to_non_nullable
              as String?,
      pendingIds: null == pendingIds
          ? _value._pendingIds
          : pendingIds // ignore: cast_nullable_to_non_nullable
              as Set<String>,
      markingAll: null == markingAll
          ? _value.markingAll
          : markingAll // ignore: cast_nullable_to_non_nullable
              as bool,
      event: freezed == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as UiEvent?,
    ));
  }
}

/// @nodoc

class _$NoticesStateImpl extends _NoticesState {
  const _$NoticesStateImpl(
      {final List<Notice> notices = const <Notice>[],
      this.filter = NoticeFilter.all,
      this.category,
      this.expandedId,
      final Set<String> pendingIds = const <String>{},
      this.markingAll = false,
      this.event})
      : _notices = notices,
        _pendingIds = pendingIds,
        super._();

  /// Every notice, newest first, before any filter is applied.
  final List<Notice> _notices;

  /// Every notice, newest first, before any filter is applied.
  @override
  @JsonKey()
  List<Notice> get notices {
    if (_notices is EqualUnmodifiableListView) return _notices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notices);
  }

  /// The "All" / "Unread" chip that is selected.
  @override
  @JsonKey()
  final NoticeFilter filter;

  /// The selected category chip, or null when no category is selected.
  @override
  final NoticeCategory? category;

  /// The notice currently open in place, or null when all are collapsed.
  @override
  final String? expandedId;

  /// IDs whose read state is being saved right now. Used to ignore a second
  /// tap on the same card while its first save is still in flight.
  final Set<String> _pendingIds;

  /// IDs whose read state is being saved right now. Used to ignore a second
  /// tap on the same card while its first save is still in flight.
  @override
  @JsonKey()
  Set<String> get pendingIds {
    if (_pendingIds is EqualUnmodifiableSetView) return _pendingIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_pendingIds);
  }

  /// True while the bulk "mark all read" request is running, so a second
  /// tap cannot start a duplicate request.
  @override
  @JsonKey()
  final bool markingAll;

  /// The latest snackbar message. The view listens for it and clears it by
  /// simply receiving a new event; it is not long-lived UI state.
  @override
  final UiEvent? event;

  @override
  String toString() {
    return 'NoticesState(notices: $notices, filter: $filter, category: $category, expandedId: $expandedId, pendingIds: $pendingIds, markingAll: $markingAll, event: $event)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NoticesStateImpl &&
            const DeepCollectionEquality().equals(other._notices, _notices) &&
            (identical(other.filter, filter) || other.filter == filter) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.expandedId, expandedId) ||
                other.expandedId == expandedId) &&
            const DeepCollectionEquality()
                .equals(other._pendingIds, _pendingIds) &&
            (identical(other.markingAll, markingAll) ||
                other.markingAll == markingAll) &&
            (identical(other.event, event) || other.event == event));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_notices),
      filter,
      category,
      expandedId,
      const DeepCollectionEquality().hash(_pendingIds),
      markingAll,
      event);

  /// Create a copy of NoticesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NoticesStateImplCopyWith<_$NoticesStateImpl> get copyWith =>
      __$$NoticesStateImplCopyWithImpl<_$NoticesStateImpl>(this, _$identity);
}

abstract class _NoticesState extends NoticesState {
  const factory _NoticesState(
      {final List<Notice> notices,
      final NoticeFilter filter,
      final NoticeCategory? category,
      final String? expandedId,
      final Set<String> pendingIds,
      final bool markingAll,
      final UiEvent? event}) = _$NoticesStateImpl;
  const _NoticesState._() : super._();

  /// Every notice, newest first, before any filter is applied.
  @override
  List<Notice> get notices;

  /// The "All" / "Unread" chip that is selected.
  @override
  NoticeFilter get filter;

  /// The selected category chip, or null when no category is selected.
  @override
  NoticeCategory? get category;

  /// The notice currently open in place, or null when all are collapsed.
  @override
  String? get expandedId;

  /// IDs whose read state is being saved right now. Used to ignore a second
  /// tap on the same card while its first save is still in flight.
  @override
  Set<String> get pendingIds;

  /// True while the bulk "mark all read" request is running, so a second
  /// tap cannot start a duplicate request.
  @override
  bool get markingAll;

  /// The latest snackbar message. The view listens for it and clears it by
  /// simply receiving a new event; it is not long-lived UI state.
  @override
  UiEvent? get event;

  /// Create a copy of NoticesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NoticesStateImplCopyWith<_$NoticesStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
