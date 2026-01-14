// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharacterState {

 CharacterResponseModel? get characterData; CharacterResponseModel? get searchedCharacter; CharacterSpecies? get species;
/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterStateCopyWith<CharacterState> get copyWith => _$CharacterStateCopyWithImpl<CharacterState>(this as CharacterState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterState&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species);

@override
String toString() {
  return 'CharacterState(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species)';
}


}

/// @nodoc
abstract mixin class $CharacterStateCopyWith<$Res>  {
  factory $CharacterStateCopyWith(CharacterState value, $Res Function(CharacterState) _then) = _$CharacterStateCopyWithImpl;
@useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species
});


$CharacterResponseModelCopyWith<$Res>? get characterData;$CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class _$CharacterStateCopyWithImpl<$Res>
    implements $CharacterStateCopyWith<$Res> {
  _$CharacterStateCopyWithImpl(this._self, this._then);

  final CharacterState _self;
  final $Res Function(CharacterState) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,}) {
  return _then(_self.copyWith(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,
  ));
}
/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}


/// Adds pattern-matching-related methods to [CharacterState].
extension CharacterStatePatterns on CharacterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Init value)?  init,TResult Function( _LoadingGetCharacter value)?  loadingGetCharacter,TResult Function( _SuccessGetCharacter value)?  successGetCharacter,TResult Function( _FailedGetCharacter value)?  failedGetCharacter,TResult Function( _LoadingGetNextCharacter value)?  loadingGetNextCharacter,TResult Function( _SuccessGetNextCharacter value)?  successGetNextCharacter,TResult Function( _FailedGetNextCharacter value)?  failedGetNextCharacter,TResult Function( _LoadingSearchCharacter value)?  loadingSearchCharacter,TResult Function( _SuccessSearchCharacter value)?  successSearchCharacter,TResult Function( _ResetSearchCharacter value)?  resetSearchCharacter,TResult Function( _FailedSearchCharacter value)?  failedSearchCharacter,TResult Function( _LoadingNextSearchCharacter value)?  loadingNextSearchCharacter,TResult Function( _SuccessNextSearchCharacter value)?  successNextSearchCharacter,TResult Function( _FailedNextSearchCharacter value)?  failedNextSearchCharacter,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _LoadingGetCharacter() when loadingGetCharacter != null:
return loadingGetCharacter(_that);case _SuccessGetCharacter() when successGetCharacter != null:
return successGetCharacter(_that);case _FailedGetCharacter() when failedGetCharacter != null:
return failedGetCharacter(_that);case _LoadingGetNextCharacter() when loadingGetNextCharacter != null:
return loadingGetNextCharacter(_that);case _SuccessGetNextCharacter() when successGetNextCharacter != null:
return successGetNextCharacter(_that);case _FailedGetNextCharacter() when failedGetNextCharacter != null:
return failedGetNextCharacter(_that);case _LoadingSearchCharacter() when loadingSearchCharacter != null:
return loadingSearchCharacter(_that);case _SuccessSearchCharacter() when successSearchCharacter != null:
return successSearchCharacter(_that);case _ResetSearchCharacter() when resetSearchCharacter != null:
return resetSearchCharacter(_that);case _FailedSearchCharacter() when failedSearchCharacter != null:
return failedSearchCharacter(_that);case _LoadingNextSearchCharacter() when loadingNextSearchCharacter != null:
return loadingNextSearchCharacter(_that);case _SuccessNextSearchCharacter() when successNextSearchCharacter != null:
return successNextSearchCharacter(_that);case _FailedNextSearchCharacter() when failedNextSearchCharacter != null:
return failedNextSearchCharacter(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Init value)  init,required TResult Function( _LoadingGetCharacter value)  loadingGetCharacter,required TResult Function( _SuccessGetCharacter value)  successGetCharacter,required TResult Function( _FailedGetCharacter value)  failedGetCharacter,required TResult Function( _LoadingGetNextCharacter value)  loadingGetNextCharacter,required TResult Function( _SuccessGetNextCharacter value)  successGetNextCharacter,required TResult Function( _FailedGetNextCharacter value)  failedGetNextCharacter,required TResult Function( _LoadingSearchCharacter value)  loadingSearchCharacter,required TResult Function( _SuccessSearchCharacter value)  successSearchCharacter,required TResult Function( _ResetSearchCharacter value)  resetSearchCharacter,required TResult Function( _FailedSearchCharacter value)  failedSearchCharacter,required TResult Function( _LoadingNextSearchCharacter value)  loadingNextSearchCharacter,required TResult Function( _SuccessNextSearchCharacter value)  successNextSearchCharacter,required TResult Function( _FailedNextSearchCharacter value)  failedNextSearchCharacter,}){
final _that = this;
switch (_that) {
case _Init():
return init(_that);case _LoadingGetCharacter():
return loadingGetCharacter(_that);case _SuccessGetCharacter():
return successGetCharacter(_that);case _FailedGetCharacter():
return failedGetCharacter(_that);case _LoadingGetNextCharacter():
return loadingGetNextCharacter(_that);case _SuccessGetNextCharacter():
return successGetNextCharacter(_that);case _FailedGetNextCharacter():
return failedGetNextCharacter(_that);case _LoadingSearchCharacter():
return loadingSearchCharacter(_that);case _SuccessSearchCharacter():
return successSearchCharacter(_that);case _ResetSearchCharacter():
return resetSearchCharacter(_that);case _FailedSearchCharacter():
return failedSearchCharacter(_that);case _LoadingNextSearchCharacter():
return loadingNextSearchCharacter(_that);case _SuccessNextSearchCharacter():
return successNextSearchCharacter(_that);case _FailedNextSearchCharacter():
return failedNextSearchCharacter(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Init value)?  init,TResult? Function( _LoadingGetCharacter value)?  loadingGetCharacter,TResult? Function( _SuccessGetCharacter value)?  successGetCharacter,TResult? Function( _FailedGetCharacter value)?  failedGetCharacter,TResult? Function( _LoadingGetNextCharacter value)?  loadingGetNextCharacter,TResult? Function( _SuccessGetNextCharacter value)?  successGetNextCharacter,TResult? Function( _FailedGetNextCharacter value)?  failedGetNextCharacter,TResult? Function( _LoadingSearchCharacter value)?  loadingSearchCharacter,TResult? Function( _SuccessSearchCharacter value)?  successSearchCharacter,TResult? Function( _ResetSearchCharacter value)?  resetSearchCharacter,TResult? Function( _FailedSearchCharacter value)?  failedSearchCharacter,TResult? Function( _LoadingNextSearchCharacter value)?  loadingNextSearchCharacter,TResult? Function( _SuccessNextSearchCharacter value)?  successNextSearchCharacter,TResult? Function( _FailedNextSearchCharacter value)?  failedNextSearchCharacter,}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _LoadingGetCharacter() when loadingGetCharacter != null:
return loadingGetCharacter(_that);case _SuccessGetCharacter() when successGetCharacter != null:
return successGetCharacter(_that);case _FailedGetCharacter() when failedGetCharacter != null:
return failedGetCharacter(_that);case _LoadingGetNextCharacter() when loadingGetNextCharacter != null:
return loadingGetNextCharacter(_that);case _SuccessGetNextCharacter() when successGetNextCharacter != null:
return successGetNextCharacter(_that);case _FailedGetNextCharacter() when failedGetNextCharacter != null:
return failedGetNextCharacter(_that);case _LoadingSearchCharacter() when loadingSearchCharacter != null:
return loadingSearchCharacter(_that);case _SuccessSearchCharacter() when successSearchCharacter != null:
return successSearchCharacter(_that);case _ResetSearchCharacter() when resetSearchCharacter != null:
return resetSearchCharacter(_that);case _FailedSearchCharacter() when failedSearchCharacter != null:
return failedSearchCharacter(_that);case _LoadingNextSearchCharacter() when loadingNextSearchCharacter != null:
return loadingNextSearchCharacter(_that);case _SuccessNextSearchCharacter() when successNextSearchCharacter != null:
return successNextSearchCharacter(_that);case _FailedNextSearchCharacter() when failedNextSearchCharacter != null:
return failedNextSearchCharacter(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  init,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  loadingGetCharacter,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  successGetCharacter,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species,  String message)?  failedGetCharacter,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  loadingGetNextCharacter,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  successGetNextCharacter,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species,  String message)?  failedGetNextCharacter,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  loadingSearchCharacter,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  successSearchCharacter,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  resetSearchCharacter,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species,  String message)?  failedSearchCharacter,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  loadingNextSearchCharacter,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  successNextSearchCharacter,TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species,  String message)?  failedNextSearchCharacter,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that.characterData,_that.searchedCharacter,_that.species);case _LoadingGetCharacter() when loadingGetCharacter != null:
return loadingGetCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _SuccessGetCharacter() when successGetCharacter != null:
return successGetCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _FailedGetCharacter() when failedGetCharacter != null:
return failedGetCharacter(_that.characterData,_that.searchedCharacter,_that.species,_that.message);case _LoadingGetNextCharacter() when loadingGetNextCharacter != null:
return loadingGetNextCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _SuccessGetNextCharacter() when successGetNextCharacter != null:
return successGetNextCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _FailedGetNextCharacter() when failedGetNextCharacter != null:
return failedGetNextCharacter(_that.characterData,_that.searchedCharacter,_that.species,_that.message);case _LoadingSearchCharacter() when loadingSearchCharacter != null:
return loadingSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _SuccessSearchCharacter() when successSearchCharacter != null:
return successSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _ResetSearchCharacter() when resetSearchCharacter != null:
return resetSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _FailedSearchCharacter() when failedSearchCharacter != null:
return failedSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species,_that.message);case _LoadingNextSearchCharacter() when loadingNextSearchCharacter != null:
return loadingNextSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _SuccessNextSearchCharacter() when successNextSearchCharacter != null:
return successNextSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _FailedNextSearchCharacter() when failedNextSearchCharacter != null:
return failedNextSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)  init,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)  loadingGetCharacter,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)  successGetCharacter,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species,  String message)  failedGetCharacter,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)  loadingGetNextCharacter,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)  successGetNextCharacter,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species,  String message)  failedGetNextCharacter,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)  loadingSearchCharacter,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)  successSearchCharacter,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)  resetSearchCharacter,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species,  String message)  failedSearchCharacter,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)  loadingNextSearchCharacter,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)  successNextSearchCharacter,required TResult Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species,  String message)  failedNextSearchCharacter,}) {final _that = this;
switch (_that) {
case _Init():
return init(_that.characterData,_that.searchedCharacter,_that.species);case _LoadingGetCharacter():
return loadingGetCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _SuccessGetCharacter():
return successGetCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _FailedGetCharacter():
return failedGetCharacter(_that.characterData,_that.searchedCharacter,_that.species,_that.message);case _LoadingGetNextCharacter():
return loadingGetNextCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _SuccessGetNextCharacter():
return successGetNextCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _FailedGetNextCharacter():
return failedGetNextCharacter(_that.characterData,_that.searchedCharacter,_that.species,_that.message);case _LoadingSearchCharacter():
return loadingSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _SuccessSearchCharacter():
return successSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _ResetSearchCharacter():
return resetSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _FailedSearchCharacter():
return failedSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species,_that.message);case _LoadingNextSearchCharacter():
return loadingNextSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _SuccessNextSearchCharacter():
return successNextSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _FailedNextSearchCharacter():
return failedNextSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  init,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  loadingGetCharacter,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  successGetCharacter,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species,  String message)?  failedGetCharacter,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  loadingGetNextCharacter,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  successGetNextCharacter,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species,  String message)?  failedGetNextCharacter,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  loadingSearchCharacter,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  successSearchCharacter,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  resetSearchCharacter,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species,  String message)?  failedSearchCharacter,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  loadingNextSearchCharacter,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species)?  successNextSearchCharacter,TResult? Function( CharacterResponseModel? characterData,  CharacterResponseModel? searchedCharacter,  CharacterSpecies? species,  String message)?  failedNextSearchCharacter,}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that.characterData,_that.searchedCharacter,_that.species);case _LoadingGetCharacter() when loadingGetCharacter != null:
return loadingGetCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _SuccessGetCharacter() when successGetCharacter != null:
return successGetCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _FailedGetCharacter() when failedGetCharacter != null:
return failedGetCharacter(_that.characterData,_that.searchedCharacter,_that.species,_that.message);case _LoadingGetNextCharacter() when loadingGetNextCharacter != null:
return loadingGetNextCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _SuccessGetNextCharacter() when successGetNextCharacter != null:
return successGetNextCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _FailedGetNextCharacter() when failedGetNextCharacter != null:
return failedGetNextCharacter(_that.characterData,_that.searchedCharacter,_that.species,_that.message);case _LoadingSearchCharacter() when loadingSearchCharacter != null:
return loadingSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _SuccessSearchCharacter() when successSearchCharacter != null:
return successSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _ResetSearchCharacter() when resetSearchCharacter != null:
return resetSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _FailedSearchCharacter() when failedSearchCharacter != null:
return failedSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species,_that.message);case _LoadingNextSearchCharacter() when loadingNextSearchCharacter != null:
return loadingNextSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _SuccessNextSearchCharacter() when successNextSearchCharacter != null:
return successNextSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species);case _FailedNextSearchCharacter() when failedNextSearchCharacter != null:
return failedNextSearchCharacter(_that.characterData,_that.searchedCharacter,_that.species,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Init implements CharacterState {
   _Init({this.characterData = null, this.searchedCharacter = null, this.species = null});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitCopyWith<_Init> get copyWith => __$InitCopyWithImpl<_Init>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Init&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species);

@override
String toString() {
  return 'CharacterState.init(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species)';
}


}

/// @nodoc
abstract mixin class _$InitCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$InitCopyWith(_Init value, $Res Function(_Init) _then) = __$InitCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$InitCopyWithImpl<$Res>
    implements _$InitCopyWith<$Res> {
  __$InitCopyWithImpl(this._self, this._then);

  final _Init _self;
  final $Res Function(_Init) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,}) {
  return _then(_Init(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _LoadingGetCharacter implements CharacterState {
   _LoadingGetCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingGetCharacterCopyWith<_LoadingGetCharacter> get copyWith => __$LoadingGetCharacterCopyWithImpl<_LoadingGetCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadingGetCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species);

@override
String toString() {
  return 'CharacterState.loadingGetCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species)';
}


}

/// @nodoc
abstract mixin class _$LoadingGetCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$LoadingGetCharacterCopyWith(_LoadingGetCharacter value, $Res Function(_LoadingGetCharacter) _then) = __$LoadingGetCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$LoadingGetCharacterCopyWithImpl<$Res>
    implements _$LoadingGetCharacterCopyWith<$Res> {
  __$LoadingGetCharacterCopyWithImpl(this._self, this._then);

  final _LoadingGetCharacter _self;
  final $Res Function(_LoadingGetCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,}) {
  return _then(_LoadingGetCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _SuccessGetCharacter implements CharacterState {
   _SuccessGetCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessGetCharacterCopyWith<_SuccessGetCharacter> get copyWith => __$SuccessGetCharacterCopyWithImpl<_SuccessGetCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessGetCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species);

@override
String toString() {
  return 'CharacterState.successGetCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species)';
}


}

/// @nodoc
abstract mixin class _$SuccessGetCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$SuccessGetCharacterCopyWith(_SuccessGetCharacter value, $Res Function(_SuccessGetCharacter) _then) = __$SuccessGetCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$SuccessGetCharacterCopyWithImpl<$Res>
    implements _$SuccessGetCharacterCopyWith<$Res> {
  __$SuccessGetCharacterCopyWithImpl(this._self, this._then);

  final _SuccessGetCharacter _self;
  final $Res Function(_SuccessGetCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,}) {
  return _then(_SuccessGetCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _FailedGetCharacter implements CharacterState {
   _FailedGetCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null, required this.message});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;
 final  String message;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailedGetCharacterCopyWith<_FailedGetCharacter> get copyWith => __$FailedGetCharacterCopyWithImpl<_FailedGetCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FailedGetCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species,message);

@override
String toString() {
  return 'CharacterState.failedGetCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species, message: $message)';
}


}

/// @nodoc
abstract mixin class _$FailedGetCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$FailedGetCharacterCopyWith(_FailedGetCharacter value, $Res Function(_FailedGetCharacter) _then) = __$FailedGetCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species, String message
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$FailedGetCharacterCopyWithImpl<$Res>
    implements _$FailedGetCharacterCopyWith<$Res> {
  __$FailedGetCharacterCopyWithImpl(this._self, this._then);

  final _FailedGetCharacter _self;
  final $Res Function(_FailedGetCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,Object? message = null,}) {
  return _then(_FailedGetCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _LoadingGetNextCharacter implements CharacterState {
   _LoadingGetNextCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingGetNextCharacterCopyWith<_LoadingGetNextCharacter> get copyWith => __$LoadingGetNextCharacterCopyWithImpl<_LoadingGetNextCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadingGetNextCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species);

@override
String toString() {
  return 'CharacterState.loadingGetNextCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species)';
}


}

/// @nodoc
abstract mixin class _$LoadingGetNextCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$LoadingGetNextCharacterCopyWith(_LoadingGetNextCharacter value, $Res Function(_LoadingGetNextCharacter) _then) = __$LoadingGetNextCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$LoadingGetNextCharacterCopyWithImpl<$Res>
    implements _$LoadingGetNextCharacterCopyWith<$Res> {
  __$LoadingGetNextCharacterCopyWithImpl(this._self, this._then);

  final _LoadingGetNextCharacter _self;
  final $Res Function(_LoadingGetNextCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,}) {
  return _then(_LoadingGetNextCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _SuccessGetNextCharacter implements CharacterState {
   _SuccessGetNextCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessGetNextCharacterCopyWith<_SuccessGetNextCharacter> get copyWith => __$SuccessGetNextCharacterCopyWithImpl<_SuccessGetNextCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessGetNextCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species);

@override
String toString() {
  return 'CharacterState.successGetNextCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species)';
}


}

/// @nodoc
abstract mixin class _$SuccessGetNextCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$SuccessGetNextCharacterCopyWith(_SuccessGetNextCharacter value, $Res Function(_SuccessGetNextCharacter) _then) = __$SuccessGetNextCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$SuccessGetNextCharacterCopyWithImpl<$Res>
    implements _$SuccessGetNextCharacterCopyWith<$Res> {
  __$SuccessGetNextCharacterCopyWithImpl(this._self, this._then);

  final _SuccessGetNextCharacter _self;
  final $Res Function(_SuccessGetNextCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,}) {
  return _then(_SuccessGetNextCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _FailedGetNextCharacter implements CharacterState {
   _FailedGetNextCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null, required this.message});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;
 final  String message;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailedGetNextCharacterCopyWith<_FailedGetNextCharacter> get copyWith => __$FailedGetNextCharacterCopyWithImpl<_FailedGetNextCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FailedGetNextCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species,message);

@override
String toString() {
  return 'CharacterState.failedGetNextCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species, message: $message)';
}


}

/// @nodoc
abstract mixin class _$FailedGetNextCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$FailedGetNextCharacterCopyWith(_FailedGetNextCharacter value, $Res Function(_FailedGetNextCharacter) _then) = __$FailedGetNextCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species, String message
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$FailedGetNextCharacterCopyWithImpl<$Res>
    implements _$FailedGetNextCharacterCopyWith<$Res> {
  __$FailedGetNextCharacterCopyWithImpl(this._self, this._then);

  final _FailedGetNextCharacter _self;
  final $Res Function(_FailedGetNextCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,Object? message = null,}) {
  return _then(_FailedGetNextCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _LoadingSearchCharacter implements CharacterState {
   _LoadingSearchCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingSearchCharacterCopyWith<_LoadingSearchCharacter> get copyWith => __$LoadingSearchCharacterCopyWithImpl<_LoadingSearchCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadingSearchCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species);

@override
String toString() {
  return 'CharacterState.loadingSearchCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species)';
}


}

/// @nodoc
abstract mixin class _$LoadingSearchCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$LoadingSearchCharacterCopyWith(_LoadingSearchCharacter value, $Res Function(_LoadingSearchCharacter) _then) = __$LoadingSearchCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$LoadingSearchCharacterCopyWithImpl<$Res>
    implements _$LoadingSearchCharacterCopyWith<$Res> {
  __$LoadingSearchCharacterCopyWithImpl(this._self, this._then);

  final _LoadingSearchCharacter _self;
  final $Res Function(_LoadingSearchCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,}) {
  return _then(_LoadingSearchCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _SuccessSearchCharacter implements CharacterState {
   _SuccessSearchCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessSearchCharacterCopyWith<_SuccessSearchCharacter> get copyWith => __$SuccessSearchCharacterCopyWithImpl<_SuccessSearchCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessSearchCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species);

@override
String toString() {
  return 'CharacterState.successSearchCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species)';
}


}

/// @nodoc
abstract mixin class _$SuccessSearchCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$SuccessSearchCharacterCopyWith(_SuccessSearchCharacter value, $Res Function(_SuccessSearchCharacter) _then) = __$SuccessSearchCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$SuccessSearchCharacterCopyWithImpl<$Res>
    implements _$SuccessSearchCharacterCopyWith<$Res> {
  __$SuccessSearchCharacterCopyWithImpl(this._self, this._then);

  final _SuccessSearchCharacter _self;
  final $Res Function(_SuccessSearchCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,}) {
  return _then(_SuccessSearchCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _ResetSearchCharacter implements CharacterState {
   _ResetSearchCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetSearchCharacterCopyWith<_ResetSearchCharacter> get copyWith => __$ResetSearchCharacterCopyWithImpl<_ResetSearchCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetSearchCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species);

@override
String toString() {
  return 'CharacterState.resetSearchCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species)';
}


}

/// @nodoc
abstract mixin class _$ResetSearchCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$ResetSearchCharacterCopyWith(_ResetSearchCharacter value, $Res Function(_ResetSearchCharacter) _then) = __$ResetSearchCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$ResetSearchCharacterCopyWithImpl<$Res>
    implements _$ResetSearchCharacterCopyWith<$Res> {
  __$ResetSearchCharacterCopyWithImpl(this._self, this._then);

  final _ResetSearchCharacter _self;
  final $Res Function(_ResetSearchCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,}) {
  return _then(_ResetSearchCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _FailedSearchCharacter implements CharacterState {
   _FailedSearchCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null, required this.message});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;
 final  String message;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailedSearchCharacterCopyWith<_FailedSearchCharacter> get copyWith => __$FailedSearchCharacterCopyWithImpl<_FailedSearchCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FailedSearchCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species,message);

@override
String toString() {
  return 'CharacterState.failedSearchCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species, message: $message)';
}


}

/// @nodoc
abstract mixin class _$FailedSearchCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$FailedSearchCharacterCopyWith(_FailedSearchCharacter value, $Res Function(_FailedSearchCharacter) _then) = __$FailedSearchCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species, String message
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$FailedSearchCharacterCopyWithImpl<$Res>
    implements _$FailedSearchCharacterCopyWith<$Res> {
  __$FailedSearchCharacterCopyWithImpl(this._self, this._then);

  final _FailedSearchCharacter _self;
  final $Res Function(_FailedSearchCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,Object? message = null,}) {
  return _then(_FailedSearchCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _LoadingNextSearchCharacter implements CharacterState {
   _LoadingNextSearchCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingNextSearchCharacterCopyWith<_LoadingNextSearchCharacter> get copyWith => __$LoadingNextSearchCharacterCopyWithImpl<_LoadingNextSearchCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadingNextSearchCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species);

@override
String toString() {
  return 'CharacterState.loadingNextSearchCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species)';
}


}

/// @nodoc
abstract mixin class _$LoadingNextSearchCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$LoadingNextSearchCharacterCopyWith(_LoadingNextSearchCharacter value, $Res Function(_LoadingNextSearchCharacter) _then) = __$LoadingNextSearchCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$LoadingNextSearchCharacterCopyWithImpl<$Res>
    implements _$LoadingNextSearchCharacterCopyWith<$Res> {
  __$LoadingNextSearchCharacterCopyWithImpl(this._self, this._then);

  final _LoadingNextSearchCharacter _self;
  final $Res Function(_LoadingNextSearchCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,}) {
  return _then(_LoadingNextSearchCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _SuccessNextSearchCharacter implements CharacterState {
   _SuccessNextSearchCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessNextSearchCharacterCopyWith<_SuccessNextSearchCharacter> get copyWith => __$SuccessNextSearchCharacterCopyWithImpl<_SuccessNextSearchCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessNextSearchCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species);

@override
String toString() {
  return 'CharacterState.successNextSearchCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species)';
}


}

/// @nodoc
abstract mixin class _$SuccessNextSearchCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$SuccessNextSearchCharacterCopyWith(_SuccessNextSearchCharacter value, $Res Function(_SuccessNextSearchCharacter) _then) = __$SuccessNextSearchCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$SuccessNextSearchCharacterCopyWithImpl<$Res>
    implements _$SuccessNextSearchCharacterCopyWith<$Res> {
  __$SuccessNextSearchCharacterCopyWithImpl(this._self, this._then);

  final _SuccessNextSearchCharacter _self;
  final $Res Function(_SuccessNextSearchCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,}) {
  return _then(_SuccessNextSearchCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

/// @nodoc


class _FailedNextSearchCharacter implements CharacterState {
   _FailedNextSearchCharacter({this.characterData = null, this.searchedCharacter = null, this.species = null, required this.message});
  

@override@JsonKey() final  CharacterResponseModel? characterData;
@override@JsonKey() final  CharacterResponseModel? searchedCharacter;
@override@JsonKey() final  CharacterSpecies? species;
 final  String message;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailedNextSearchCharacterCopyWith<_FailedNextSearchCharacter> get copyWith => __$FailedNextSearchCharacterCopyWithImpl<_FailedNextSearchCharacter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FailedNextSearchCharacter&&(identical(other.characterData, characterData) || other.characterData == characterData)&&(identical(other.searchedCharacter, searchedCharacter) || other.searchedCharacter == searchedCharacter)&&(identical(other.species, species) || other.species == species)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,characterData,searchedCharacter,species,message);

@override
String toString() {
  return 'CharacterState.failedNextSearchCharacter(characterData: $characterData, searchedCharacter: $searchedCharacter, species: $species, message: $message)';
}


}

/// @nodoc
abstract mixin class _$FailedNextSearchCharacterCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory _$FailedNextSearchCharacterCopyWith(_FailedNextSearchCharacter value, $Res Function(_FailedNextSearchCharacter) _then) = __$FailedNextSearchCharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterResponseModel? characterData, CharacterResponseModel? searchedCharacter, CharacterSpecies? species, String message
});


@override $CharacterResponseModelCopyWith<$Res>? get characterData;@override $CharacterResponseModelCopyWith<$Res>? get searchedCharacter;

}
/// @nodoc
class __$FailedNextSearchCharacterCopyWithImpl<$Res>
    implements _$FailedNextSearchCharacterCopyWith<$Res> {
  __$FailedNextSearchCharacterCopyWithImpl(this._self, this._then);

  final _FailedNextSearchCharacter _self;
  final $Res Function(_FailedNextSearchCharacter) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterData = freezed,Object? searchedCharacter = freezed,Object? species = freezed,Object? message = null,}) {
  return _then(_FailedNextSearchCharacter(
characterData: freezed == characterData ? _self.characterData : characterData // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,searchedCharacter: freezed == searchedCharacter ? _self.searchedCharacter : searchedCharacter // ignore: cast_nullable_to_non_nullable
as CharacterResponseModel?,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as CharacterSpecies?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get characterData {
    if (_self.characterData == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.characterData!, (value) {
    return _then(_self.copyWith(characterData: value));
  });
}/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterResponseModelCopyWith<$Res>? get searchedCharacter {
    if (_self.searchedCharacter == null) {
    return null;
  }

  return $CharacterResponseModelCopyWith<$Res>(_self.searchedCharacter!, (value) {
    return _then(_self.copyWith(searchedCharacter: value));
  });
}
}

// dart format on
