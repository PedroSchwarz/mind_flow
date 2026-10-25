// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AnswerState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnswerState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnswerState()';
}


}

/// @nodoc
class $AnswerStateCopyWith<$Res>  {
$AnswerStateCopyWith(AnswerState _, $Res Function(AnswerState) __);
}


/// Adds pattern-matching-related methods to [AnswerState].
extension AnswerStatePatterns on AnswerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AnswerInitial value)?  initial,TResult Function( AnswerLoading value)?  loading,TResult Function( AnswerSuccess value)?  success,TResult Function( AnswerHistory value)?  history,TResult Function( AnswerFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AnswerInitial() when initial != null:
return initial(_that);case AnswerLoading() when loading != null:
return loading(_that);case AnswerSuccess() when success != null:
return success(_that);case AnswerHistory() when history != null:
return history(_that);case AnswerFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AnswerInitial value)  initial,required TResult Function( AnswerLoading value)  loading,required TResult Function( AnswerSuccess value)  success,required TResult Function( AnswerHistory value)  history,required TResult Function( AnswerFailure value)  failure,}){
final _that = this;
switch (_that) {
case AnswerInitial():
return initial(_that);case AnswerLoading():
return loading(_that);case AnswerSuccess():
return success(_that);case AnswerHistory():
return history(_that);case AnswerFailure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AnswerInitial value)?  initial,TResult? Function( AnswerLoading value)?  loading,TResult? Function( AnswerSuccess value)?  success,TResult? Function( AnswerHistory value)?  history,TResult? Function( AnswerFailure value)?  failure,}){
final _that = this;
switch (_that) {
case AnswerInitial() when initial != null:
return initial(_that);case AnswerLoading() when loading != null:
return loading(_that);case AnswerSuccess() when success != null:
return success(_that);case AnswerHistory() when history != null:
return history(_that);case AnswerFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( String partial)?  loading,TResult Function( String answer,  Conversation? conversation,  AnswerInsights? insights,  bool isWritingNotes)?  success,TResult Function( ConversationThread thread)?  history,TResult Function( QuestionFailure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AnswerInitial() when initial != null:
return initial();case AnswerLoading() when loading != null:
return loading(_that.partial);case AnswerSuccess() when success != null:
return success(_that.answer,_that.conversation,_that.insights,_that.isWritingNotes);case AnswerHistory() when history != null:
return history(_that.thread);case AnswerFailure() when failure != null:
return failure(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( String partial)  loading,required TResult Function( String answer,  Conversation? conversation,  AnswerInsights? insights,  bool isWritingNotes)  success,required TResult Function( ConversationThread thread)  history,required TResult Function( QuestionFailure failure)  failure,}) {final _that = this;
switch (_that) {
case AnswerInitial():
return initial();case AnswerLoading():
return loading(_that.partial);case AnswerSuccess():
return success(_that.answer,_that.conversation,_that.insights,_that.isWritingNotes);case AnswerHistory():
return history(_that.thread);case AnswerFailure():
return failure(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( String partial)?  loading,TResult? Function( String answer,  Conversation? conversation,  AnswerInsights? insights,  bool isWritingNotes)?  success,TResult? Function( ConversationThread thread)?  history,TResult? Function( QuestionFailure failure)?  failure,}) {final _that = this;
switch (_that) {
case AnswerInitial() when initial != null:
return initial();case AnswerLoading() when loading != null:
return loading(_that.partial);case AnswerSuccess() when success != null:
return success(_that.answer,_that.conversation,_that.insights,_that.isWritingNotes);case AnswerHistory() when history != null:
return history(_that.thread);case AnswerFailure() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AnswerInitial implements AnswerState {
  const AnswerInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnswerInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnswerState.initial()';
}


}




/// @nodoc


class AnswerLoading implements AnswerState {
  const AnswerLoading({this.partial = ''});
  

@JsonKey() final  String partial;

/// Create a copy of AnswerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnswerLoadingCopyWith<AnswerLoading> get copyWith => _$AnswerLoadingCopyWithImpl<AnswerLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnswerLoading&&(identical(other.partial, partial) || other.partial == partial));
}


@override
int get hashCode => Object.hash(runtimeType,partial);

@override
String toString() {
  return 'AnswerState.loading(partial: $partial)';
}


}

/// @nodoc
abstract mixin class $AnswerLoadingCopyWith<$Res> implements $AnswerStateCopyWith<$Res> {
  factory $AnswerLoadingCopyWith(AnswerLoading value, $Res Function(AnswerLoading) _then) = _$AnswerLoadingCopyWithImpl;
@useResult
$Res call({
 String partial
});




}
/// @nodoc
class _$AnswerLoadingCopyWithImpl<$Res>
    implements $AnswerLoadingCopyWith<$Res> {
  _$AnswerLoadingCopyWithImpl(this._self, this._then);

  final AnswerLoading _self;
  final $Res Function(AnswerLoading) _then;

/// Create a copy of AnswerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? partial = null,}) {
  return _then(AnswerLoading(
partial: null == partial ? _self.partial : partial // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AnswerSuccess implements AnswerState {
  const AnswerSuccess(this.answer, {this.conversation, this.insights, this.isWritingNotes = false});
  

 final  String answer;
 final  Conversation? conversation;
 final  AnswerInsights? insights;
@JsonKey() final  bool isWritingNotes;

/// Create a copy of AnswerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnswerSuccessCopyWith<AnswerSuccess> get copyWith => _$AnswerSuccessCopyWithImpl<AnswerSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnswerSuccess&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.conversation, conversation) || other.conversation == conversation)&&(identical(other.insights, insights) || other.insights == insights)&&(identical(other.isWritingNotes, isWritingNotes) || other.isWritingNotes == isWritingNotes));
}


@override
int get hashCode => Object.hash(runtimeType,answer,conversation,insights,isWritingNotes);

@override
String toString() {
  return 'AnswerState.success(answer: $answer, conversation: $conversation, insights: $insights, isWritingNotes: $isWritingNotes)';
}


}

/// @nodoc
abstract mixin class $AnswerSuccessCopyWith<$Res> implements $AnswerStateCopyWith<$Res> {
  factory $AnswerSuccessCopyWith(AnswerSuccess value, $Res Function(AnswerSuccess) _then) = _$AnswerSuccessCopyWithImpl;
@useResult
$Res call({
 String answer, Conversation? conversation, AnswerInsights? insights, bool isWritingNotes
});


$ConversationCopyWith<$Res>? get conversation;$AnswerInsightsCopyWith<$Res>? get insights;

}
/// @nodoc
class _$AnswerSuccessCopyWithImpl<$Res>
    implements $AnswerSuccessCopyWith<$Res> {
  _$AnswerSuccessCopyWithImpl(this._self, this._then);

  final AnswerSuccess _self;
  final $Res Function(AnswerSuccess) _then;

/// Create a copy of AnswerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? answer = null,Object? conversation = freezed,Object? insights = freezed,Object? isWritingNotes = null,}) {
  return _then(AnswerSuccess(
null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,conversation: freezed == conversation ? _self.conversation : conversation // ignore: cast_nullable_to_non_nullable
as Conversation?,insights: freezed == insights ? _self.insights : insights // ignore: cast_nullable_to_non_nullable
as AnswerInsights?,isWritingNotes: null == isWritingNotes ? _self.isWritingNotes : isWritingNotes // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AnswerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConversationCopyWith<$Res>? get conversation {
    if (_self.conversation == null) {
    return null;
  }

  return $ConversationCopyWith<$Res>(_self.conversation!, (value) {
    return _then(_self.copyWith(conversation: value));
  });
}/// Create a copy of AnswerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnswerInsightsCopyWith<$Res>? get insights {
    if (_self.insights == null) {
    return null;
  }

  return $AnswerInsightsCopyWith<$Res>(_self.insights!, (value) {
    return _then(_self.copyWith(insights: value));
  });
}
}

/// @nodoc


class AnswerHistory implements AnswerState {
  const AnswerHistory(this.thread);
  

 final  ConversationThread thread;

/// Create a copy of AnswerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnswerHistoryCopyWith<AnswerHistory> get copyWith => _$AnswerHistoryCopyWithImpl<AnswerHistory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnswerHistory&&(identical(other.thread, thread) || other.thread == thread));
}


@override
int get hashCode => Object.hash(runtimeType,thread);

@override
String toString() {
  return 'AnswerState.history(thread: $thread)';
}


}

/// @nodoc
abstract mixin class $AnswerHistoryCopyWith<$Res> implements $AnswerStateCopyWith<$Res> {
  factory $AnswerHistoryCopyWith(AnswerHistory value, $Res Function(AnswerHistory) _then) = _$AnswerHistoryCopyWithImpl;
@useResult
$Res call({
 ConversationThread thread
});


$ConversationThreadCopyWith<$Res> get thread;

}
/// @nodoc
class _$AnswerHistoryCopyWithImpl<$Res>
    implements $AnswerHistoryCopyWith<$Res> {
  _$AnswerHistoryCopyWithImpl(this._self, this._then);

  final AnswerHistory _self;
  final $Res Function(AnswerHistory) _then;

/// Create a copy of AnswerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? thread = null,}) {
  return _then(AnswerHistory(
null == thread ? _self.thread : thread // ignore: cast_nullable_to_non_nullable
as ConversationThread,
  ));
}

/// Create a copy of AnswerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConversationThreadCopyWith<$Res> get thread {
  
  return $ConversationThreadCopyWith<$Res>(_self.thread, (value) {
    return _then(_self.copyWith(thread: value));
  });
}
}

/// @nodoc


class AnswerFailure implements AnswerState {
  const AnswerFailure(this.failure);
  

 final  QuestionFailure failure;

/// Create a copy of AnswerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnswerFailureCopyWith<AnswerFailure> get copyWith => _$AnswerFailureCopyWithImpl<AnswerFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnswerFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'AnswerState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AnswerFailureCopyWith<$Res> implements $AnswerStateCopyWith<$Res> {
  factory $AnswerFailureCopyWith(AnswerFailure value, $Res Function(AnswerFailure) _then) = _$AnswerFailureCopyWithImpl;
@useResult
$Res call({
 QuestionFailure failure
});




}
/// @nodoc
class _$AnswerFailureCopyWithImpl<$Res>
    implements $AnswerFailureCopyWith<$Res> {
  _$AnswerFailureCopyWithImpl(this._self, this._then);

  final AnswerFailure _self;
  final $Res Function(AnswerFailure) _then;

/// Create a copy of AnswerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AnswerFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuestionFailure,
  ));
}


}

/// @nodoc
mixin _$HomeState {

 String get question; User? get user; AnswerState get answer; UserInterest? get selectedInterest;/// A photo or PDF to ask about, sent with [question].
 Attachment? get attachment;/// Most recent conversations for [selectedInterest] (all interests when
/// it's `null`). `null` until the first rows are read from the database.
 List<Conversation>? get history;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.question, question) || other.question == question)&&(identical(other.user, user) || other.user == user)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.selectedInterest, selectedInterest) || other.selectedInterest == selectedInterest)&&(identical(other.attachment, attachment) || other.attachment == attachment)&&const DeepCollectionEquality().equals(other.history, history));
}


@override
int get hashCode => Object.hash(runtimeType,question,user,answer,selectedInterest,attachment,const DeepCollectionEquality().hash(history));

@override
String toString() {
  return 'HomeState(question: $question, user: $user, answer: $answer, selectedInterest: $selectedInterest, attachment: $attachment, history: $history)';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 String question, User? user, AnswerState answer, UserInterest? selectedInterest, Attachment? attachment, List<Conversation>? history
});


$UserCopyWith<$Res>? get user;$AnswerStateCopyWith<$Res> get answer;$AttachmentCopyWith<$Res>? get attachment;

}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? question = null,Object? user = freezed,Object? answer = null,Object? selectedInterest = freezed,Object? attachment = freezed,Object? history = freezed,}) {
  return _then(_self.copyWith(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User?,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as AnswerState,selectedInterest: freezed == selectedInterest ? _self.selectedInterest : selectedInterest // ignore: cast_nullable_to_non_nullable
as UserInterest?,attachment: freezed == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as Attachment?,history: freezed == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<Conversation>?,
  ));
}
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnswerStateCopyWith<$Res> get answer {
  
  return $AnswerStateCopyWith<$Res>(_self.answer, (value) {
    return _then(_self.copyWith(answer: value));
  });
}/// Create a copy of HomeState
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
}
}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String question,  User? user,  AnswerState answer,  UserInterest? selectedInterest,  Attachment? attachment,  List<Conversation>? history)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.question,_that.user,_that.answer,_that.selectedInterest,_that.attachment,_that.history);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String question,  User? user,  AnswerState answer,  UserInterest? selectedInterest,  Attachment? attachment,  List<Conversation>? history)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.question,_that.user,_that.answer,_that.selectedInterest,_that.attachment,_that.history);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String question,  User? user,  AnswerState answer,  UserInterest? selectedInterest,  Attachment? attachment,  List<Conversation>? history)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.question,_that.user,_that.answer,_that.selectedInterest,_that.attachment,_that.history);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState extends HomeState {
  const _HomeState({required this.question, required this.user, required this.answer, this.selectedInterest, this.attachment, final  List<Conversation>? history}): _history = history,super._();
  

@override final  String question;
@override final  User? user;
@override final  AnswerState answer;
@override final  UserInterest? selectedInterest;
/// A photo or PDF to ask about, sent with [question].
@override final  Attachment? attachment;
/// Most recent conversations for [selectedInterest] (all interests when
/// it's `null`). `null` until the first rows are read from the database.
 final  List<Conversation>? _history;
/// Most recent conversations for [selectedInterest] (all interests when
/// it's `null`). `null` until the first rows are read from the database.
@override List<Conversation>? get history {
  final value = _history;
  if (value == null) return null;
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.question, question) || other.question == question)&&(identical(other.user, user) || other.user == user)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.selectedInterest, selectedInterest) || other.selectedInterest == selectedInterest)&&(identical(other.attachment, attachment) || other.attachment == attachment)&&const DeepCollectionEquality().equals(other._history, _history));
}


@override
int get hashCode => Object.hash(runtimeType,question,user,answer,selectedInterest,attachment,const DeepCollectionEquality().hash(_history));

@override
String toString() {
  return 'HomeState(question: $question, user: $user, answer: $answer, selectedInterest: $selectedInterest, attachment: $attachment, history: $history)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 String question, User? user, AnswerState answer, UserInterest? selectedInterest, Attachment? attachment, List<Conversation>? history
});


@override $UserCopyWith<$Res>? get user;@override $AnswerStateCopyWith<$Res> get answer;@override $AttachmentCopyWith<$Res>? get attachment;

}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? question = null,Object? user = freezed,Object? answer = null,Object? selectedInterest = freezed,Object? attachment = freezed,Object? history = freezed,}) {
  return _then(_HomeState(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User?,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as AnswerState,selectedInterest: freezed == selectedInterest ? _self.selectedInterest : selectedInterest // ignore: cast_nullable_to_non_nullable
as UserInterest?,attachment: freezed == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as Attachment?,history: freezed == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<Conversation>?,
  ));
}

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnswerStateCopyWith<$Res> get answer {
  
  return $AnswerStateCopyWith<$Res>(_self.answer, (value) {
    return _then(_self.copyWith(answer: value));
  });
}/// Create a copy of HomeState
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
}
}

// dart format on
