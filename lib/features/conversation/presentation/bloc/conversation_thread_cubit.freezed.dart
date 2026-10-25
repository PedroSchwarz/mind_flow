// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversation_thread_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConversationThreadState {

/// `false` until the thread is first read from the database.
 bool get isLoaded;/// `null` once loaded means the conversation no longer exists.
 ConversationThread? get thread;/// What's typed in the composer. Restored there when a reply fails.
 String get draft;/// The photo or PDF in the composer, sent with [draft].
 Attachment? get attachment;/// The message being answered: shown at the bottom of the thread until
/// the reply is stored.
 String? get pending;/// The attachment sent with [pending], shown above it.
 Attachment? get sendingAttachment;/// Attachments sent while the thread is open, by the id of the question
/// they went with. They aren't stored: once the thread is closed, its
/// answers are what's left of them.
 Map<String, Attachment> get sent;/// The answer to [pending] written so far.
 String get partialAnswer;/// Study notes are being written for the latest answer.
 bool get isWritingNotes; QuestionFailure? get failure;/// The lesson being started, until its first answer is saved. Kept after
/// a failure so it can be retried.
 LessonRequest? get lesson;
/// Create a copy of ConversationThreadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationThreadStateCopyWith<ConversationThreadState> get copyWith => _$ConversationThreadStateCopyWithImpl<ConversationThreadState>(this as ConversationThreadState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationThreadState&&(identical(other.isLoaded, isLoaded) || other.isLoaded == isLoaded)&&(identical(other.thread, thread) || other.thread == thread)&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.attachment, attachment) || other.attachment == attachment)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.sendingAttachment, sendingAttachment) || other.sendingAttachment == sendingAttachment)&&const DeepCollectionEquality().equals(other.sent, sent)&&(identical(other.partialAnswer, partialAnswer) || other.partialAnswer == partialAnswer)&&(identical(other.isWritingNotes, isWritingNotes) || other.isWritingNotes == isWritingNotes)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.lesson, lesson) || other.lesson == lesson));
}


@override
int get hashCode => Object.hash(runtimeType,isLoaded,thread,draft,attachment,pending,sendingAttachment,const DeepCollectionEquality().hash(sent),partialAnswer,isWritingNotes,failure,lesson);

@override
String toString() {
  return 'ConversationThreadState(isLoaded: $isLoaded, thread: $thread, draft: $draft, attachment: $attachment, pending: $pending, sendingAttachment: $sendingAttachment, sent: $sent, partialAnswer: $partialAnswer, isWritingNotes: $isWritingNotes, failure: $failure, lesson: $lesson)';
}


}

/// @nodoc
abstract mixin class $ConversationThreadStateCopyWith<$Res>  {
  factory $ConversationThreadStateCopyWith(ConversationThreadState value, $Res Function(ConversationThreadState) _then) = _$ConversationThreadStateCopyWithImpl;
@useResult
$Res call({
 bool isLoaded, ConversationThread? thread, String draft, Attachment? attachment, String? pending, Attachment? sendingAttachment, Map<String, Attachment> sent, String partialAnswer, bool isWritingNotes, QuestionFailure? failure, LessonRequest? lesson
});


$ConversationThreadCopyWith<$Res>? get thread;$AttachmentCopyWith<$Res>? get attachment;$AttachmentCopyWith<$Res>? get sendingAttachment;$LessonRequestCopyWith<$Res>? get lesson;

}
/// @nodoc
class _$ConversationThreadStateCopyWithImpl<$Res>
    implements $ConversationThreadStateCopyWith<$Res> {
  _$ConversationThreadStateCopyWithImpl(this._self, this._then);

  final ConversationThreadState _self;
  final $Res Function(ConversationThreadState) _then;

/// Create a copy of ConversationThreadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoaded = null,Object? thread = freezed,Object? draft = null,Object? attachment = freezed,Object? pending = freezed,Object? sendingAttachment = freezed,Object? sent = null,Object? partialAnswer = null,Object? isWritingNotes = null,Object? failure = freezed,Object? lesson = freezed,}) {
  return _then(_self.copyWith(
isLoaded: null == isLoaded ? _self.isLoaded : isLoaded // ignore: cast_nullable_to_non_nullable
as bool,thread: freezed == thread ? _self.thread : thread // ignore: cast_nullable_to_non_nullable
as ConversationThread?,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as String,attachment: freezed == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as Attachment?,pending: freezed == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as String?,sendingAttachment: freezed == sendingAttachment ? _self.sendingAttachment : sendingAttachment // ignore: cast_nullable_to_non_nullable
as Attachment?,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as Map<String, Attachment>,partialAnswer: null == partialAnswer ? _self.partialAnswer : partialAnswer // ignore: cast_nullable_to_non_nullable
as String,isWritingNotes: null == isWritingNotes ? _self.isWritingNotes : isWritingNotes // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuestionFailure?,lesson: freezed == lesson ? _self.lesson : lesson // ignore: cast_nullable_to_non_nullable
as LessonRequest?,
  ));
}
/// Create a copy of ConversationThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConversationThreadCopyWith<$Res>? get thread {
    if (_self.thread == null) {
    return null;
  }

  return $ConversationThreadCopyWith<$Res>(_self.thread!, (value) {
    return _then(_self.copyWith(thread: value));
  });
}/// Create a copy of ConversationThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttachmentCopyWith<$Res>? get attachment {
    if (_self.attachment == null) {
    return null;
  }

  return $AttachmentCopyWith<$Res>(_self.attachment!, (value) {
    return _then(_self.copyWith(attachment: value));
  });
}/// Create a copy of ConversationThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttachmentCopyWith<$Res>? get sendingAttachment {
    if (_self.sendingAttachment == null) {
    return null;
  }

  return $AttachmentCopyWith<$Res>(_self.sendingAttachment!, (value) {
    return _then(_self.copyWith(sendingAttachment: value));
  });
}/// Create a copy of ConversationThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LessonRequestCopyWith<$Res>? get lesson {
    if (_self.lesson == null) {
    return null;
  }

  return $LessonRequestCopyWith<$Res>(_self.lesson!, (value) {
    return _then(_self.copyWith(lesson: value));
  });
}
}


/// Adds pattern-matching-related methods to [ConversationThreadState].
extension ConversationThreadStatePatterns on ConversationThreadState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversationThreadState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversationThreadState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversationThreadState value)  $default,){
final _that = this;
switch (_that) {
case _ConversationThreadState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversationThreadState value)?  $default,){
final _that = this;
switch (_that) {
case _ConversationThreadState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoaded,  ConversationThread? thread,  String draft,  Attachment? attachment,  String? pending,  Attachment? sendingAttachment,  Map<String, Attachment> sent,  String partialAnswer,  bool isWritingNotes,  QuestionFailure? failure,  LessonRequest? lesson)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversationThreadState() when $default != null:
return $default(_that.isLoaded,_that.thread,_that.draft,_that.attachment,_that.pending,_that.sendingAttachment,_that.sent,_that.partialAnswer,_that.isWritingNotes,_that.failure,_that.lesson);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoaded,  ConversationThread? thread,  String draft,  Attachment? attachment,  String? pending,  Attachment? sendingAttachment,  Map<String, Attachment> sent,  String partialAnswer,  bool isWritingNotes,  QuestionFailure? failure,  LessonRequest? lesson)  $default,) {final _that = this;
switch (_that) {
case _ConversationThreadState():
return $default(_that.isLoaded,_that.thread,_that.draft,_that.attachment,_that.pending,_that.sendingAttachment,_that.sent,_that.partialAnswer,_that.isWritingNotes,_that.failure,_that.lesson);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoaded,  ConversationThread? thread,  String draft,  Attachment? attachment,  String? pending,  Attachment? sendingAttachment,  Map<String, Attachment> sent,  String partialAnswer,  bool isWritingNotes,  QuestionFailure? failure,  LessonRequest? lesson)?  $default,) {final _that = this;
switch (_that) {
case _ConversationThreadState() when $default != null:
return $default(_that.isLoaded,_that.thread,_that.draft,_that.attachment,_that.pending,_that.sendingAttachment,_that.sent,_that.partialAnswer,_that.isWritingNotes,_that.failure,_that.lesson);case _:
  return null;

}
}

}

/// @nodoc


class _ConversationThreadState extends ConversationThreadState {
  const _ConversationThreadState({required this.isLoaded, required this.thread, required this.draft, this.attachment, this.pending, this.sendingAttachment, final  Map<String, Attachment> sent = const {}, this.partialAnswer = '', this.isWritingNotes = false, this.failure, this.lesson}): _sent = sent,super._();
  

/// `false` until the thread is first read from the database.
@override final  bool isLoaded;
/// `null` once loaded means the conversation no longer exists.
@override final  ConversationThread? thread;
/// What's typed in the composer. Restored there when a reply fails.
@override final  String draft;
/// The photo or PDF in the composer, sent with [draft].
@override final  Attachment? attachment;
/// The message being answered: shown at the bottom of the thread until
/// the reply is stored.
@override final  String? pending;
/// The attachment sent with [pending], shown above it.
@override final  Attachment? sendingAttachment;
/// Attachments sent while the thread is open, by the id of the question
/// they went with. They aren't stored: once the thread is closed, its
/// answers are what's left of them.
 final  Map<String, Attachment> _sent;
/// Attachments sent while the thread is open, by the id of the question
/// they went with. They aren't stored: once the thread is closed, its
/// answers are what's left of them.
@override@JsonKey() Map<String, Attachment> get sent {
  if (_sent is EqualUnmodifiableMapView) return _sent;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_sent);
}

/// The answer to [pending] written so far.
@override@JsonKey() final  String partialAnswer;
/// Study notes are being written for the latest answer.
@override@JsonKey() final  bool isWritingNotes;
@override final  QuestionFailure? failure;
/// The lesson being started, until its first answer is saved. Kept after
/// a failure so it can be retried.
@override final  LessonRequest? lesson;

/// Create a copy of ConversationThreadState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationThreadStateCopyWith<_ConversationThreadState> get copyWith => __$ConversationThreadStateCopyWithImpl<_ConversationThreadState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversationThreadState&&(identical(other.isLoaded, isLoaded) || other.isLoaded == isLoaded)&&(identical(other.thread, thread) || other.thread == thread)&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.attachment, attachment) || other.attachment == attachment)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.sendingAttachment, sendingAttachment) || other.sendingAttachment == sendingAttachment)&&const DeepCollectionEquality().equals(other._sent, _sent)&&(identical(other.partialAnswer, partialAnswer) || other.partialAnswer == partialAnswer)&&(identical(other.isWritingNotes, isWritingNotes) || other.isWritingNotes == isWritingNotes)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.lesson, lesson) || other.lesson == lesson));
}


@override
int get hashCode => Object.hash(runtimeType,isLoaded,thread,draft,attachment,pending,sendingAttachment,const DeepCollectionEquality().hash(_sent),partialAnswer,isWritingNotes,failure,lesson);

@override
String toString() {
  return 'ConversationThreadState(isLoaded: $isLoaded, thread: $thread, draft: $draft, attachment: $attachment, pending: $pending, sendingAttachment: $sendingAttachment, sent: $sent, partialAnswer: $partialAnswer, isWritingNotes: $isWritingNotes, failure: $failure, lesson: $lesson)';
}


}

/// @nodoc
abstract mixin class _$ConversationThreadStateCopyWith<$Res> implements $ConversationThreadStateCopyWith<$Res> {
  factory _$ConversationThreadStateCopyWith(_ConversationThreadState value, $Res Function(_ConversationThreadState) _then) = __$ConversationThreadStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoaded, ConversationThread? thread, String draft, Attachment? attachment, String? pending, Attachment? sendingAttachment, Map<String, Attachment> sent, String partialAnswer, bool isWritingNotes, QuestionFailure? failure, LessonRequest? lesson
});


@override $ConversationThreadCopyWith<$Res>? get thread;@override $AttachmentCopyWith<$Res>? get attachment;@override $AttachmentCopyWith<$Res>? get sendingAttachment;@override $LessonRequestCopyWith<$Res>? get lesson;

}
/// @nodoc
class __$ConversationThreadStateCopyWithImpl<$Res>
    implements _$ConversationThreadStateCopyWith<$Res> {
  __$ConversationThreadStateCopyWithImpl(this._self, this._then);

  final _ConversationThreadState _self;
  final $Res Function(_ConversationThreadState) _then;

/// Create a copy of ConversationThreadState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoaded = null,Object? thread = freezed,Object? draft = null,Object? attachment = freezed,Object? pending = freezed,Object? sendingAttachment = freezed,Object? sent = null,Object? partialAnswer = null,Object? isWritingNotes = null,Object? failure = freezed,Object? lesson = freezed,}) {
  return _then(_ConversationThreadState(
isLoaded: null == isLoaded ? _self.isLoaded : isLoaded // ignore: cast_nullable_to_non_nullable
as bool,thread: freezed == thread ? _self.thread : thread // ignore: cast_nullable_to_non_nullable
as ConversationThread?,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as String,attachment: freezed == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as Attachment?,pending: freezed == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as String?,sendingAttachment: freezed == sendingAttachment ? _self.sendingAttachment : sendingAttachment // ignore: cast_nullable_to_non_nullable
as Attachment?,sent: null == sent ? _self._sent : sent // ignore: cast_nullable_to_non_nullable
as Map<String, Attachment>,partialAnswer: null == partialAnswer ? _self.partialAnswer : partialAnswer // ignore: cast_nullable_to_non_nullable
as String,isWritingNotes: null == isWritingNotes ? _self.isWritingNotes : isWritingNotes // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuestionFailure?,lesson: freezed == lesson ? _self.lesson : lesson // ignore: cast_nullable_to_non_nullable
as LessonRequest?,
  ));
}

/// Create a copy of ConversationThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConversationThreadCopyWith<$Res>? get thread {
    if (_self.thread == null) {
    return null;
  }

  return $ConversationThreadCopyWith<$Res>(_self.thread!, (value) {
    return _then(_self.copyWith(thread: value));
  });
}/// Create a copy of ConversationThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttachmentCopyWith<$Res>? get attachment {
    if (_self.attachment == null) {
    return null;
  }

  return $AttachmentCopyWith<$Res>(_self.attachment!, (value) {
    return _then(_self.copyWith(attachment: value));
  });
}/// Create a copy of ConversationThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttachmentCopyWith<$Res>? get sendingAttachment {
    if (_self.sendingAttachment == null) {
    return null;
  }

  return $AttachmentCopyWith<$Res>(_self.sendingAttachment!, (value) {
    return _then(_self.copyWith(sendingAttachment: value));
  });
}/// Create a copy of ConversationThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LessonRequestCopyWith<$Res>? get lesson {
    if (_self.lesson == null) {
    return null;
  }

  return $LessonRequestCopyWith<$Res>(_self.lesson!, (value) {
    return _then(_self.copyWith(lesson: value));
  });
}
}

// dart format on
