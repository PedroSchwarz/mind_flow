// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'learn_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LearnState {

 User? get user;/// What the next lesson is about.
 String get topic;/// A photo or PDF the next lesson teaches from, with [topic] or alone.
 Attachment? get attachment; LearningLevel get level;/// Whether the learner picked [level]; until then it follows
/// [recommendation].
 bool get isLevelChosen;/// The level past quizzes on [interest] suggest; `null` before the first
/// lesson quiz.
 LevelRecommendation? get recommendation;/// The next lesson's interest; `null` for none in particular.
 UserInterest? get interest;/// Every lesson, most recently active first. `null` until the first rows
/// are read from the database.
 List<ConversationSummary>? get lessons;/// Every learning path, newest first; `null` until read.
 List<LearningPath>? get paths;
/// Create a copy of LearnState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LearnStateCopyWith<LearnState> get copyWith => _$LearnStateCopyWithImpl<LearnState>(this as LearnState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LearnState&&(identical(other.user, user) || other.user == user)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.attachment, attachment) || other.attachment == attachment)&&(identical(other.level, level) || other.level == level)&&(identical(other.isLevelChosen, isLevelChosen) || other.isLevelChosen == isLevelChosen)&&(identical(other.recommendation, recommendation) || other.recommendation == recommendation)&&(identical(other.interest, interest) || other.interest == interest)&&const DeepCollectionEquality().equals(other.lessons, lessons)&&const DeepCollectionEquality().equals(other.paths, paths));
}


@override
int get hashCode => Object.hash(runtimeType,user,topic,attachment,level,isLevelChosen,recommendation,interest,const DeepCollectionEquality().hash(lessons),const DeepCollectionEquality().hash(paths));

@override
String toString() {
  return 'LearnState(user: $user, topic: $topic, attachment: $attachment, level: $level, isLevelChosen: $isLevelChosen, recommendation: $recommendation, interest: $interest, lessons: $lessons, paths: $paths)';
}


}

/// @nodoc
abstract mixin class $LearnStateCopyWith<$Res>  {
  factory $LearnStateCopyWith(LearnState value, $Res Function(LearnState) _then) = _$LearnStateCopyWithImpl;
@useResult
$Res call({
 User? user, String topic, Attachment? attachment, LearningLevel level, bool isLevelChosen, LevelRecommendation? recommendation, UserInterest? interest, List<ConversationSummary>? lessons, List<LearningPath>? paths
});


$UserCopyWith<$Res>? get user;$AttachmentCopyWith<$Res>? get attachment;

}
/// @nodoc
class _$LearnStateCopyWithImpl<$Res>
    implements $LearnStateCopyWith<$Res> {
  _$LearnStateCopyWithImpl(this._self, this._then);

  final LearnState _self;
  final $Res Function(LearnState) _then;

/// Create a copy of LearnState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = freezed,Object? topic = null,Object? attachment = freezed,Object? level = null,Object? isLevelChosen = null,Object? recommendation = freezed,Object? interest = freezed,Object? lessons = freezed,Object? paths = freezed,}) {
  return _then(_self.copyWith(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User?,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,attachment: freezed == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as Attachment?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as LearningLevel,isLevelChosen: null == isLevelChosen ? _self.isLevelChosen : isLevelChosen // ignore: cast_nullable_to_non_nullable
as bool,recommendation: freezed == recommendation ? _self.recommendation : recommendation // ignore: cast_nullable_to_non_nullable
as LevelRecommendation?,interest: freezed == interest ? _self.interest : interest // ignore: cast_nullable_to_non_nullable
as UserInterest?,lessons: freezed == lessons ? _self.lessons : lessons // ignore: cast_nullable_to_non_nullable
as List<ConversationSummary>?,paths: freezed == paths ? _self.paths : paths // ignore: cast_nullable_to_non_nullable
as List<LearningPath>?,
  ));
}
/// Create a copy of LearnState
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
}/// Create a copy of LearnState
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


/// Adds pattern-matching-related methods to [LearnState].
extension LearnStatePatterns on LearnState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LearnState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LearnState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LearnState value)  $default,){
final _that = this;
switch (_that) {
case _LearnState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LearnState value)?  $default,){
final _that = this;
switch (_that) {
case _LearnState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( User? user,  String topic,  Attachment? attachment,  LearningLevel level,  bool isLevelChosen,  LevelRecommendation? recommendation,  UserInterest? interest,  List<ConversationSummary>? lessons,  List<LearningPath>? paths)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LearnState() when $default != null:
return $default(_that.user,_that.topic,_that.attachment,_that.level,_that.isLevelChosen,_that.recommendation,_that.interest,_that.lessons,_that.paths);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( User? user,  String topic,  Attachment? attachment,  LearningLevel level,  bool isLevelChosen,  LevelRecommendation? recommendation,  UserInterest? interest,  List<ConversationSummary>? lessons,  List<LearningPath>? paths)  $default,) {final _that = this;
switch (_that) {
case _LearnState():
return $default(_that.user,_that.topic,_that.attachment,_that.level,_that.isLevelChosen,_that.recommendation,_that.interest,_that.lessons,_that.paths);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( User? user,  String topic,  Attachment? attachment,  LearningLevel level,  bool isLevelChosen,  LevelRecommendation? recommendation,  UserInterest? interest,  List<ConversationSummary>? lessons,  List<LearningPath>? paths)?  $default,) {final _that = this;
switch (_that) {
case _LearnState() when $default != null:
return $default(_that.user,_that.topic,_that.attachment,_that.level,_that.isLevelChosen,_that.recommendation,_that.interest,_that.lessons,_that.paths);case _:
  return null;

}
}

}

/// @nodoc


class _LearnState extends LearnState {
  const _LearnState({required this.user, required this.topic, this.attachment, this.level = LearnState.defaultLevel, this.isLevelChosen = false, this.recommendation, this.interest, final  List<ConversationSummary>? lessons, final  List<LearningPath>? paths}): _lessons = lessons,_paths = paths,super._();
  

@override final  User? user;
/// What the next lesson is about.
@override final  String topic;
/// A photo or PDF the next lesson teaches from, with [topic] or alone.
@override final  Attachment? attachment;
@override@JsonKey() final  LearningLevel level;
/// Whether the learner picked [level]; until then it follows
/// [recommendation].
@override@JsonKey() final  bool isLevelChosen;
/// The level past quizzes on [interest] suggest; `null` before the first
/// lesson quiz.
@override final  LevelRecommendation? recommendation;
/// The next lesson's interest; `null` for none in particular.
@override final  UserInterest? interest;
/// Every lesson, most recently active first. `null` until the first rows
/// are read from the database.
 final  List<ConversationSummary>? _lessons;
/// Every lesson, most recently active first. `null` until the first rows
/// are read from the database.
@override List<ConversationSummary>? get lessons {
  final value = _lessons;
  if (value == null) return null;
  if (_lessons is EqualUnmodifiableListView) return _lessons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Every learning path, newest first; `null` until read.
 final  List<LearningPath>? _paths;
/// Every learning path, newest first; `null` until read.
@override List<LearningPath>? get paths {
  final value = _paths;
  if (value == null) return null;
  if (_paths is EqualUnmodifiableListView) return _paths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of LearnState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LearnStateCopyWith<_LearnState> get copyWith => __$LearnStateCopyWithImpl<_LearnState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LearnState&&(identical(other.user, user) || other.user == user)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.attachment, attachment) || other.attachment == attachment)&&(identical(other.level, level) || other.level == level)&&(identical(other.isLevelChosen, isLevelChosen) || other.isLevelChosen == isLevelChosen)&&(identical(other.recommendation, recommendation) || other.recommendation == recommendation)&&(identical(other.interest, interest) || other.interest == interest)&&const DeepCollectionEquality().equals(other._lessons, _lessons)&&const DeepCollectionEquality().equals(other._paths, _paths));
}


@override
int get hashCode => Object.hash(runtimeType,user,topic,attachment,level,isLevelChosen,recommendation,interest,const DeepCollectionEquality().hash(_lessons),const DeepCollectionEquality().hash(_paths));

@override
String toString() {
  return 'LearnState(user: $user, topic: $topic, attachment: $attachment, level: $level, isLevelChosen: $isLevelChosen, recommendation: $recommendation, interest: $interest, lessons: $lessons, paths: $paths)';
}


}

/// @nodoc
abstract mixin class _$LearnStateCopyWith<$Res> implements $LearnStateCopyWith<$Res> {
  factory _$LearnStateCopyWith(_LearnState value, $Res Function(_LearnState) _then) = __$LearnStateCopyWithImpl;
@override @useResult
$Res call({
 User? user, String topic, Attachment? attachment, LearningLevel level, bool isLevelChosen, LevelRecommendation? recommendation, UserInterest? interest, List<ConversationSummary>? lessons, List<LearningPath>? paths
});


@override $UserCopyWith<$Res>? get user;@override $AttachmentCopyWith<$Res>? get attachment;

}
/// @nodoc
class __$LearnStateCopyWithImpl<$Res>
    implements _$LearnStateCopyWith<$Res> {
  __$LearnStateCopyWithImpl(this._self, this._then);

  final _LearnState _self;
  final $Res Function(_LearnState) _then;

/// Create a copy of LearnState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = freezed,Object? topic = null,Object? attachment = freezed,Object? level = null,Object? isLevelChosen = null,Object? recommendation = freezed,Object? interest = freezed,Object? lessons = freezed,Object? paths = freezed,}) {
  return _then(_LearnState(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User?,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,attachment: freezed == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as Attachment?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as LearningLevel,isLevelChosen: null == isLevelChosen ? _self.isLevelChosen : isLevelChosen // ignore: cast_nullable_to_non_nullable
as bool,recommendation: freezed == recommendation ? _self.recommendation : recommendation // ignore: cast_nullable_to_non_nullable
as LevelRecommendation?,interest: freezed == interest ? _self.interest : interest // ignore: cast_nullable_to_non_nullable
as UserInterest?,lessons: freezed == lessons ? _self._lessons : lessons // ignore: cast_nullable_to_non_nullable
as List<ConversationSummary>?,paths: freezed == paths ? _self._paths : paths // ignore: cast_nullable_to_non_nullable
as List<LearningPath>?,
  ));
}

/// Create a copy of LearnState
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
}/// Create a copy of LearnState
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
