// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CharacterResponseModel {

 InfoModel? get info; List<CharacterModel>? get results;
/// Create a copy of CharacterResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<CharacterResponseModel> get copyWith => _$CharacterResponseModelCopyWithImpl<CharacterResponseModel>(this as CharacterResponseModel, _$identity);

  /// Serializes this CharacterResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterResponseModel&&(identical(other.info, info) || other.info == info)&&const DeepCollectionEquality().equals(other.results, results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,info,const DeepCollectionEquality().hash(results));

@override
String toString() {
  return 'CharacterResponseModel(info: $info, results: $results)';
}


}

/// @nodoc
abstract mixin class $CharacterResponseModelCopyWith<$Res>  {
  factory $CharacterResponseModelCopyWith(CharacterResponseModel value, $Res Function(CharacterResponseModel) _then) = _$CharacterResponseModelCopyWithImpl;
@useResult
$Res call({
 InfoModel? info, List<CharacterModel>? results
});


$InfoModelCopyWith<$Res>? get info;

}
/// @nodoc
class _$CharacterResponseModelCopyWithImpl<$Res>
    implements $CharacterResponseModelCopyWith<$Res> {
  _$CharacterResponseModelCopyWithImpl(this._self, this._then);

  final CharacterResponseModel _self;
  final $Res Function(CharacterResponseModel) _then;

/// Create a copy of CharacterResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? info = freezed,Object? results = freezed,}) {
  return _then(_self.copyWith(
info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as InfoModel?,results: freezed == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<CharacterModel>?,
  ));
}
/// Create a copy of CharacterResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfoModelCopyWith<$Res>? get info {
    if (_self.info == null) {
    return null;
  }

  return $InfoModelCopyWith<$Res>(_self.info!, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// Adds pattern-matching-related methods to [CharacterResponseModel].
extension CharacterResponseModelPatterns on CharacterResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharacterResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharacterResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharacterResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CharacterResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharacterResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CharacterResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InfoModel? info,  List<CharacterModel>? results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharacterResponseModel() when $default != null:
return $default(_that.info,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InfoModel? info,  List<CharacterModel>? results)  $default,) {final _that = this;
switch (_that) {
case _CharacterResponseModel():
return $default(_that.info,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InfoModel? info,  List<CharacterModel>? results)?  $default,) {final _that = this;
switch (_that) {
case _CharacterResponseModel() when $default != null:
return $default(_that.info,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CharacterResponseModel implements CharacterResponseModel {
   _CharacterResponseModel({required this.info, required final  List<CharacterModel>? results}): _results = results;
  factory _CharacterResponseModel.fromJson(Map<String, dynamic> json) => _$CharacterResponseModelFromJson(json);

@override final  InfoModel? info;
 final  List<CharacterModel>? _results;
@override List<CharacterModel>? get results {
  final value = _results;
  if (value == null) return null;
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of CharacterResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterResponseModelCopyWith<_CharacterResponseModel> get copyWith => __$CharacterResponseModelCopyWithImpl<_CharacterResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CharacterResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharacterResponseModel&&(identical(other.info, info) || other.info == info)&&const DeepCollectionEquality().equals(other._results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,info,const DeepCollectionEquality().hash(_results));

@override
String toString() {
  return 'CharacterResponseModel(info: $info, results: $results)';
}


}

/// @nodoc
abstract mixin class _$CharacterResponseModelCopyWith<$Res> implements $CharacterResponseModelCopyWith<$Res> {
  factory _$CharacterResponseModelCopyWith(_CharacterResponseModel value, $Res Function(_CharacterResponseModel) _then) = __$CharacterResponseModelCopyWithImpl;
@override @useResult
$Res call({
 InfoModel? info, List<CharacterModel>? results
});


@override $InfoModelCopyWith<$Res>? get info;

}
/// @nodoc
class __$CharacterResponseModelCopyWithImpl<$Res>
    implements _$CharacterResponseModelCopyWith<$Res> {
  __$CharacterResponseModelCopyWithImpl(this._self, this._then);

  final _CharacterResponseModel _self;
  final $Res Function(_CharacterResponseModel) _then;

/// Create a copy of CharacterResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? info = freezed,Object? results = freezed,}) {
  return _then(_CharacterResponseModel(
info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as InfoModel?,results: freezed == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<CharacterModel>?,
  ));
}

/// Create a copy of CharacterResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfoModelCopyWith<$Res>? get info {
    if (_self.info == null) {
    return null;
  }

  return $InfoModelCopyWith<$Res>(_self.info!, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}

// dart format on
