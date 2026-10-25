// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_photo.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LessonPhoto {

 Uint8List get bytes;/// Such as `image/jpeg`.
 String get mimeType;/// The app's language (a BCP 47 tag), to name the photo's subject in
/// when nothing was typed.
 String get describeIn;
/// Create a copy of LessonPhoto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonPhotoCopyWith<LessonPhoto> get copyWith => _$LessonPhotoCopyWithImpl<LessonPhoto>(this as LessonPhoto, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonPhoto&&const DeepCollectionEquality().equals(other.bytes, bytes)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.describeIn, describeIn) || other.describeIn == describeIn));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bytes),mimeType,describeIn);

@override
String toString() {
  return 'LessonPhoto(bytes: $bytes, mimeType: $mimeType, describeIn: $describeIn)';
}


}

/// @nodoc
abstract mixin class $LessonPhotoCopyWith<$Res>  {
  factory $LessonPhotoCopyWith(LessonPhoto value, $Res Function(LessonPhoto) _then) = _$LessonPhotoCopyWithImpl;
@useResult
$Res call({
 Uint8List bytes, String mimeType, String describeIn
});




}
/// @nodoc
class _$LessonPhotoCopyWithImpl<$Res>
    implements $LessonPhotoCopyWith<$Res> {
  _$LessonPhotoCopyWithImpl(this._self, this._then);

  final LessonPhoto _self;
  final $Res Function(LessonPhoto) _then;

/// Create a copy of LessonPhoto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bytes = null,Object? mimeType = null,Object? describeIn = null,}) {
  return _then(_self.copyWith(
bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,describeIn: null == describeIn ? _self.describeIn : describeIn // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LessonPhoto].
extension LessonPhotoPatterns on LessonPhoto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonPhoto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonPhoto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonPhoto value)  $default,){
final _that = this;
switch (_that) {
case _LessonPhoto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonPhoto value)?  $default,){
final _that = this;
switch (_that) {
case _LessonPhoto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Uint8List bytes,  String mimeType,  String describeIn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonPhoto() when $default != null:
return $default(_that.bytes,_that.mimeType,_that.describeIn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Uint8List bytes,  String mimeType,  String describeIn)  $default,) {final _that = this;
switch (_that) {
case _LessonPhoto():
return $default(_that.bytes,_that.mimeType,_that.describeIn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Uint8List bytes,  String mimeType,  String describeIn)?  $default,) {final _that = this;
switch (_that) {
case _LessonPhoto() when $default != null:
return $default(_that.bytes,_that.mimeType,_that.describeIn);case _:
  return null;

}
}

}

/// @nodoc


class _LessonPhoto implements LessonPhoto {
  const _LessonPhoto({required this.bytes, required this.mimeType, required this.describeIn});
  

@override final  Uint8List bytes;
/// Such as `image/jpeg`.
@override final  String mimeType;
/// The app's language (a BCP 47 tag), to name the photo's subject in
/// when nothing was typed.
@override final  String describeIn;

/// Create a copy of LessonPhoto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonPhotoCopyWith<_LessonPhoto> get copyWith => __$LessonPhotoCopyWithImpl<_LessonPhoto>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonPhoto&&const DeepCollectionEquality().equals(other.bytes, bytes)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.describeIn, describeIn) || other.describeIn == describeIn));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bytes),mimeType,describeIn);

@override
String toString() {
  return 'LessonPhoto(bytes: $bytes, mimeType: $mimeType, describeIn: $describeIn)';
}


}

/// @nodoc
abstract mixin class _$LessonPhotoCopyWith<$Res> implements $LessonPhotoCopyWith<$Res> {
  factory _$LessonPhotoCopyWith(_LessonPhoto value, $Res Function(_LessonPhoto) _then) = __$LessonPhotoCopyWithImpl;
@override @useResult
$Res call({
 Uint8List bytes, String mimeType, String describeIn
});




}
/// @nodoc
class __$LessonPhotoCopyWithImpl<$Res>
    implements _$LessonPhotoCopyWith<$Res> {
  __$LessonPhotoCopyWithImpl(this._self, this._then);

  final _LessonPhoto _self;
  final $Res Function(_LessonPhoto) _then;

/// Create a copy of LessonPhoto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bytes = null,Object? mimeType = null,Object? describeIn = null,}) {
  return _then(_LessonPhoto(
bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,describeIn: null == describeIn ? _self.describeIn : describeIn // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
