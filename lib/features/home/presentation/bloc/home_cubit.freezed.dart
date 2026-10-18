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
mixin _$HomeState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState()';
}


}

/// @nodoc
class $HomeStateCopyWith<$Res>  {
$HomeStateCopyWith(HomeState _, $Res Function(HomeState) __);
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HomeStateInitial value)?  initial,TResult Function( HomeStateLoading value)?  loading,TResult Function( HomeStateSuccess value)?  success,TResult Function( HomeStateFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HomeStateInitial() when initial != null:
return initial(_that);case HomeStateLoading() when loading != null:
return loading(_that);case HomeStateSuccess() when success != null:
return success(_that);case HomeStateFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HomeStateInitial value)  initial,required TResult Function( HomeStateLoading value)  loading,required TResult Function( HomeStateSuccess value)  success,required TResult Function( HomeStateFailure value)  failure,}){
final _that = this;
switch (_that) {
case HomeStateInitial():
return initial(_that);case HomeStateLoading():
return loading(_that);case HomeStateSuccess():
return success(_that);case HomeStateFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HomeStateInitial value)?  initial,TResult? Function( HomeStateLoading value)?  loading,TResult? Function( HomeStateSuccess value)?  success,TResult? Function( HomeStateFailure value)?  failure,}){
final _that = this;
switch (_that) {
case HomeStateInitial() when initial != null:
return initial(_that);case HomeStateLoading() when loading != null:
return loading(_that);case HomeStateSuccess() when success != null:
return success(_that);case HomeStateFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String answer)?  success,TResult Function( QuestionFailure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HomeStateInitial() when initial != null:
return initial();case HomeStateLoading() when loading != null:
return loading();case HomeStateSuccess() when success != null:
return success(_that.answer);case HomeStateFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String answer)  success,required TResult Function( QuestionFailure failure)  failure,}) {final _that = this;
switch (_that) {
case HomeStateInitial():
return initial();case HomeStateLoading():
return loading();case HomeStateSuccess():
return success(_that.answer);case HomeStateFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String answer)?  success,TResult? Function( QuestionFailure failure)?  failure,}) {final _that = this;
switch (_that) {
case HomeStateInitial() when initial != null:
return initial();case HomeStateLoading() when loading != null:
return loading();case HomeStateSuccess() when success != null:
return success(_that.answer);case HomeStateFailure() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class HomeStateInitial implements HomeState {
  const HomeStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState.initial()';
}


}




/// @nodoc


class HomeStateLoading implements HomeState {
  const HomeStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState.loading()';
}


}




/// @nodoc


class HomeStateSuccess implements HomeState {
  const HomeStateSuccess({required this.answer});
  

 final  String answer;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateSuccessCopyWith<HomeStateSuccess> get copyWith => _$HomeStateSuccessCopyWithImpl<HomeStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeStateSuccess&&(identical(other.answer, answer) || other.answer == answer));
}


@override
int get hashCode => Object.hash(runtimeType,answer);

@override
String toString() {
  return 'HomeState.success(answer: $answer)';
}


}

/// @nodoc
abstract mixin class $HomeStateSuccessCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory $HomeStateSuccessCopyWith(HomeStateSuccess value, $Res Function(HomeStateSuccess) _then) = _$HomeStateSuccessCopyWithImpl;
@useResult
$Res call({
 String answer
});




}
/// @nodoc
class _$HomeStateSuccessCopyWithImpl<$Res>
    implements $HomeStateSuccessCopyWith<$Res> {
  _$HomeStateSuccessCopyWithImpl(this._self, this._then);

  final HomeStateSuccess _self;
  final $Res Function(HomeStateSuccess) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? answer = null,}) {
  return _then(HomeStateSuccess(
answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class HomeStateFailure implements HomeState {
  const HomeStateFailure({required this.failure});
  

 final  QuestionFailure failure;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateFailureCopyWith<HomeStateFailure> get copyWith => _$HomeStateFailureCopyWithImpl<HomeStateFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeStateFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'HomeState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $HomeStateFailureCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory $HomeStateFailureCopyWith(HomeStateFailure value, $Res Function(HomeStateFailure) _then) = _$HomeStateFailureCopyWithImpl;
@useResult
$Res call({
 QuestionFailure failure
});




}
/// @nodoc
class _$HomeStateFailureCopyWithImpl<$Res>
    implements $HomeStateFailureCopyWith<$Res> {
  _$HomeStateFailureCopyWithImpl(this._self, this._then);

  final HomeStateFailure _self;
  final $Res Function(HomeStateFailure) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(HomeStateFailure(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuestionFailure,
  ));
}


}

// dart format on
