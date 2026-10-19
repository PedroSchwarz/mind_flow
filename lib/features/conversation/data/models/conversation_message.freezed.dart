// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversation_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConversationMessage {

 String get id; MessageRole get role; String get text; DateTime get createdAt;/// Study notes for an answer; `null` for questions and until they're
/// generated.
 AnswerInsights? get insights;
/// Create a copy of ConversationMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationMessageCopyWith<ConversationMessage> get copyWith => _$ConversationMessageCopyWithImpl<ConversationMessage>(this as ConversationMessage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.role, role) || other.role == role)&&(identical(other.text, text) || other.text == text)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.insights, insights) || other.insights == insights));
}


@override
int get hashCode => Object.hash(runtimeType,id,role,text,createdAt,insights);

@override
String toString() {
  return 'ConversationMessage(id: $id, role: $role, text: $text, createdAt: $createdAt, insights: $insights)';
}


}

/// @nodoc
abstract mixin class $ConversationMessageCopyWith<$Res>  {
  factory $ConversationMessageCopyWith(ConversationMessage value, $Res Function(ConversationMessage) _then) = _$ConversationMessageCopyWithImpl;
@useResult
$Res call({
 String id, MessageRole role, String text, DateTime createdAt, AnswerInsights? insights
});


$AnswerInsightsCopyWith<$Res>? get insights;

}
/// @nodoc
class _$ConversationMessageCopyWithImpl<$Res>
    implements $ConversationMessageCopyWith<$Res> {
  _$ConversationMessageCopyWithImpl(this._self, this._then);

  final ConversationMessage _self;
  final $Res Function(ConversationMessage) _then;

/// Create a copy of ConversationMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? role = null,Object? text = null,Object? createdAt = null,Object? insights = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as MessageRole,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,insights: freezed == insights ? _self.insights : insights // ignore: cast_nullable_to_non_nullable
as AnswerInsights?,
  ));
}
/// Create a copy of ConversationMessage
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


/// Adds pattern-matching-related methods to [ConversationMessage].
extension ConversationMessagePatterns on ConversationMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversationMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversationMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversationMessage value)  $default,){
final _that = this;
switch (_that) {
case _ConversationMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversationMessage value)?  $default,){
final _that = this;
switch (_that) {
case _ConversationMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  MessageRole role,  String text,  DateTime createdAt,  AnswerInsights? insights)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversationMessage() when $default != null:
return $default(_that.id,_that.role,_that.text,_that.createdAt,_that.insights);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  MessageRole role,  String text,  DateTime createdAt,  AnswerInsights? insights)  $default,) {final _that = this;
switch (_that) {
case _ConversationMessage():
return $default(_that.id,_that.role,_that.text,_that.createdAt,_that.insights);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  MessageRole role,  String text,  DateTime createdAt,  AnswerInsights? insights)?  $default,) {final _that = this;
switch (_that) {
case _ConversationMessage() when $default != null:
return $default(_that.id,_that.role,_that.text,_that.createdAt,_that.insights);case _:
  return null;

}
}

}

/// @nodoc


class _ConversationMessage implements ConversationMessage {
  const _ConversationMessage({required this.id, required this.role, required this.text, required this.createdAt, this.insights});
  

@override final  String id;
@override final  MessageRole role;
@override final  String text;
@override final  DateTime createdAt;
/// Study notes for an answer; `null` for questions and until they're
/// generated.
@override final  AnswerInsights? insights;

/// Create a copy of ConversationMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationMessageCopyWith<_ConversationMessage> get copyWith => __$ConversationMessageCopyWithImpl<_ConversationMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversationMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.role, role) || other.role == role)&&(identical(other.text, text) || other.text == text)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.insights, insights) || other.insights == insights));
}


@override
int get hashCode => Object.hash(runtimeType,id,role,text,createdAt,insights);

@override
String toString() {
  return 'ConversationMessage(id: $id, role: $role, text: $text, createdAt: $createdAt, insights: $insights)';
}


}

/// @nodoc
abstract mixin class _$ConversationMessageCopyWith<$Res> implements $ConversationMessageCopyWith<$Res> {
  factory _$ConversationMessageCopyWith(_ConversationMessage value, $Res Function(_ConversationMessage) _then) = __$ConversationMessageCopyWithImpl;
@override @useResult
$Res call({
 String id, MessageRole role, String text, DateTime createdAt, AnswerInsights? insights
});


@override $AnswerInsightsCopyWith<$Res>? get insights;

}
/// @nodoc
class __$ConversationMessageCopyWithImpl<$Res>
    implements _$ConversationMessageCopyWith<$Res> {
  __$ConversationMessageCopyWithImpl(this._self, this._then);

  final _ConversationMessage _self;
  final $Res Function(_ConversationMessage) _then;

/// Create a copy of ConversationMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? role = null,Object? text = null,Object? createdAt = null,Object? insights = freezed,}) {
  return _then(_ConversationMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as MessageRole,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,insights: freezed == insights ? _self.insights : insights // ignore: cast_nullable_to_non_nullable
as AnswerInsights?,
  ));
}

/// Create a copy of ConversationMessage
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

// dart format on
