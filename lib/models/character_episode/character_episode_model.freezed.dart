// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_episode_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CharacterEpisodeModel {

 String? get id; String? get name; String? get airDate; String? get episode; String? get created;
/// Create a copy of CharacterEpisodeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterEpisodeModelCopyWith<CharacterEpisodeModel> get copyWith => _$CharacterEpisodeModelCopyWithImpl<CharacterEpisodeModel>(this as CharacterEpisodeModel, _$identity);

  /// Serializes this CharacterEpisodeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterEpisodeModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.airDate, airDate) || other.airDate == airDate)&&(identical(other.episode, episode) || other.episode == episode)&&(identical(other.created, created) || other.created == created));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,airDate,episode,created);

@override
String toString() {
  return 'CharacterEpisodeModel(id: $id, name: $name, airDate: $airDate, episode: $episode, created: $created)';
}


}

/// @nodoc
abstract mixin class $CharacterEpisodeModelCopyWith<$Res>  {
  factory $CharacterEpisodeModelCopyWith(CharacterEpisodeModel value, $Res Function(CharacterEpisodeModel) _then) = _$CharacterEpisodeModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? name, String? airDate, String? episode, String? created
});




}
/// @nodoc
class _$CharacterEpisodeModelCopyWithImpl<$Res>
    implements $CharacterEpisodeModelCopyWith<$Res> {
  _$CharacterEpisodeModelCopyWithImpl(this._self, this._then);

  final CharacterEpisodeModel _self;
  final $Res Function(CharacterEpisodeModel) _then;

/// Create a copy of CharacterEpisodeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? airDate = freezed,Object? episode = freezed,Object? created = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,airDate: freezed == airDate ? _self.airDate : airDate // ignore: cast_nullable_to_non_nullable
as String?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String?,created: freezed == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CharacterEpisodeModel].
extension CharacterEpisodeModelPatterns on CharacterEpisodeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharacterEpisodeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharacterEpisodeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharacterEpisodeModel value)  $default,){
final _that = this;
switch (_that) {
case _CharacterEpisodeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharacterEpisodeModel value)?  $default,){
final _that = this;
switch (_that) {
case _CharacterEpisodeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name,  String? airDate,  String? episode,  String? created)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharacterEpisodeModel() when $default != null:
return $default(_that.id,_that.name,_that.airDate,_that.episode,_that.created);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name,  String? airDate,  String? episode,  String? created)  $default,) {final _that = this;
switch (_that) {
case _CharacterEpisodeModel():
return $default(_that.id,_that.name,_that.airDate,_that.episode,_that.created);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name,  String? airDate,  String? episode,  String? created)?  $default,) {final _that = this;
switch (_that) {
case _CharacterEpisodeModel() when $default != null:
return $default(_that.id,_that.name,_that.airDate,_that.episode,_that.created);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CharacterEpisodeModel implements CharacterEpisodeModel {
   _CharacterEpisodeModel({this.id, this.name, this.airDate, this.episode, this.created});
  factory _CharacterEpisodeModel.fromJson(Map<String, dynamic> json) => _$CharacterEpisodeModelFromJson(json);

@override final  String? id;
@override final  String? name;
@override final  String? airDate;
@override final  String? episode;
@override final  String? created;

/// Create a copy of CharacterEpisodeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterEpisodeModelCopyWith<_CharacterEpisodeModel> get copyWith => __$CharacterEpisodeModelCopyWithImpl<_CharacterEpisodeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CharacterEpisodeModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharacterEpisodeModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.airDate, airDate) || other.airDate == airDate)&&(identical(other.episode, episode) || other.episode == episode)&&(identical(other.created, created) || other.created == created));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,airDate,episode,created);

@override
String toString() {
  return 'CharacterEpisodeModel(id: $id, name: $name, airDate: $airDate, episode: $episode, created: $created)';
}


}

/// @nodoc
abstract mixin class _$CharacterEpisodeModelCopyWith<$Res> implements $CharacterEpisodeModelCopyWith<$Res> {
  factory _$CharacterEpisodeModelCopyWith(_CharacterEpisodeModel value, $Res Function(_CharacterEpisodeModel) _then) = __$CharacterEpisodeModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name, String? airDate, String? episode, String? created
});




}
/// @nodoc
class __$CharacterEpisodeModelCopyWithImpl<$Res>
    implements _$CharacterEpisodeModelCopyWith<$Res> {
  __$CharacterEpisodeModelCopyWithImpl(this._self, this._then);

  final _CharacterEpisodeModel _self;
  final $Res Function(_CharacterEpisodeModel) _then;

/// Create a copy of CharacterEpisodeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? airDate = freezed,Object? episode = freezed,Object? created = freezed,}) {
  return _then(_CharacterEpisodeModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,airDate: freezed == airDate ? _self.airDate : airDate // ignore: cast_nullable_to_non_nullable
as String?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String?,created: freezed == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
