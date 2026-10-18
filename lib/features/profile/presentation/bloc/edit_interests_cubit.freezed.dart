// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_interests_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditInterestsState {

/// The interests as stored; the selection is compared against them.
 Set<UserInterest> get saved; Set<UserInterest> get interests; bool get isSaving; bool get isSaved; EditInterestsError? get error;
/// Create a copy of EditInterestsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditInterestsStateCopyWith<EditInterestsState> get copyWith => _$EditInterestsStateCopyWithImpl<EditInterestsState>(this as EditInterestsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditInterestsState&&const DeepCollectionEquality().equals(other.saved, saved)&&const DeepCollectionEquality().equals(other.interests, interests)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(saved),const DeepCollectionEquality().hash(interests),isSaving,isSaved,error);

@override
String toString() {
  return 'EditInterestsState(saved: $saved, interests: $interests, isSaving: $isSaving, isSaved: $isSaved, error: $error)';
}


}

/// @nodoc
abstract mixin class $EditInterestsStateCopyWith<$Res>  {
  factory $EditInterestsStateCopyWith(EditInterestsState value, $Res Function(EditInterestsState) _then) = _$EditInterestsStateCopyWithImpl;
@useResult
$Res call({
 Set<UserInterest> saved, Set<UserInterest> interests, bool isSaving, bool isSaved, EditInterestsError? error
});




}
/// @nodoc
class _$EditInterestsStateCopyWithImpl<$Res>
    implements $EditInterestsStateCopyWith<$Res> {
  _$EditInterestsStateCopyWithImpl(this._self, this._then);

  final EditInterestsState _self;
  final $Res Function(EditInterestsState) _then;

/// Create a copy of EditInterestsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? saved = null,Object? interests = null,Object? isSaving = null,Object? isSaved = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as Set<UserInterest>,interests: null == interests ? _self.interests : interests // ignore: cast_nullable_to_non_nullable
as Set<UserInterest>,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as EditInterestsError?,
  ));
}

}


/// Adds pattern-matching-related methods to [EditInterestsState].
extension EditInterestsStatePatterns on EditInterestsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditInterestsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditInterestsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditInterestsState value)  $default,){
final _that = this;
switch (_that) {
case _EditInterestsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditInterestsState value)?  $default,){
final _that = this;
switch (_that) {
case _EditInterestsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<UserInterest> saved,  Set<UserInterest> interests,  bool isSaving,  bool isSaved,  EditInterestsError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditInterestsState() when $default != null:
return $default(_that.saved,_that.interests,_that.isSaving,_that.isSaved,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<UserInterest> saved,  Set<UserInterest> interests,  bool isSaving,  bool isSaved,  EditInterestsError? error)  $default,) {final _that = this;
switch (_that) {
case _EditInterestsState():
return $default(_that.saved,_that.interests,_that.isSaving,_that.isSaved,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<UserInterest> saved,  Set<UserInterest> interests,  bool isSaving,  bool isSaved,  EditInterestsError? error)?  $default,) {final _that = this;
switch (_that) {
case _EditInterestsState() when $default != null:
return $default(_that.saved,_that.interests,_that.isSaving,_that.isSaved,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _EditInterestsState extends EditInterestsState {
  const _EditInterestsState({required final  Set<UserInterest> saved, required final  Set<UserInterest> interests, this.isSaving = false, this.isSaved = false, this.error}): _saved = saved,_interests = interests,super._();
  

/// The interests as stored; the selection is compared against them.
 final  Set<UserInterest> _saved;
/// The interests as stored; the selection is compared against them.
@override Set<UserInterest> get saved {
  if (_saved is EqualUnmodifiableSetView) return _saved;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_saved);
}

 final  Set<UserInterest> _interests;
@override Set<UserInterest> get interests {
  if (_interests is EqualUnmodifiableSetView) return _interests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_interests);
}

@override@JsonKey() final  bool isSaving;
@override@JsonKey() final  bool isSaved;
@override final  EditInterestsError? error;

/// Create a copy of EditInterestsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditInterestsStateCopyWith<_EditInterestsState> get copyWith => __$EditInterestsStateCopyWithImpl<_EditInterestsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditInterestsState&&const DeepCollectionEquality().equals(other._saved, _saved)&&const DeepCollectionEquality().equals(other._interests, _interests)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_saved),const DeepCollectionEquality().hash(_interests),isSaving,isSaved,error);

@override
String toString() {
  return 'EditInterestsState(saved: $saved, interests: $interests, isSaving: $isSaving, isSaved: $isSaved, error: $error)';
}


}

/// @nodoc
abstract mixin class _$EditInterestsStateCopyWith<$Res> implements $EditInterestsStateCopyWith<$Res> {
  factory _$EditInterestsStateCopyWith(_EditInterestsState value, $Res Function(_EditInterestsState) _then) = __$EditInterestsStateCopyWithImpl;
@override @useResult
$Res call({
 Set<UserInterest> saved, Set<UserInterest> interests, bool isSaving, bool isSaved, EditInterestsError? error
});




}
/// @nodoc
class __$EditInterestsStateCopyWithImpl<$Res>
    implements _$EditInterestsStateCopyWith<$Res> {
  __$EditInterestsStateCopyWithImpl(this._self, this._then);

  final _EditInterestsState _self;
  final $Res Function(_EditInterestsState) _then;

/// Create a copy of EditInterestsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? saved = null,Object? interests = null,Object? isSaving = null,Object? isSaved = null,Object? error = freezed,}) {
  return _then(_EditInterestsState(
saved: null == saved ? _self._saved : saved // ignore: cast_nullable_to_non_nullable
as Set<UserInterest>,interests: null == interests ? _self._interests : interests // ignore: cast_nullable_to_non_nullable
as Set<UserInterest>,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as EditInterestsError?,
  ));
}


}

// dart format on
