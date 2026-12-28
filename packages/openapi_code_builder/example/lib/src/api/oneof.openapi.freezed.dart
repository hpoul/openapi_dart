// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'oneof.openapi.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Pet {

@JsonKey(name: 'id', includeIfNull: false)@ApiUuidJsonConverter() ApiUuid get id;@JsonKey(name: 'name', includeIfNull: false) String get name;
/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetCopyWith<Pet> get copyWith => _$PetCopyWithImpl<Pet>(this as Pet, _$identity);

  /// Serializes this Pet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pet&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);



}

/// @nodoc
abstract mixin class $PetCopyWith<$Res>  {
  factory $PetCopyWith(Pet value, $Res Function(Pet) _then) = _$PetCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', includeIfNull: false)@ApiUuidJsonConverter() ApiUuid id,@JsonKey(name: 'name', includeIfNull: false) String name
});




}
/// @nodoc
class _$PetCopyWithImpl<$Res>
    implements $PetCopyWith<$Res> {
  _$PetCopyWithImpl(this._self, this._then);

  final Pet _self;
  final $Res Function(Pet) _then;

/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ApiUuid,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Pet].
extension PetPatterns on Pet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pet value)  $default,){
final _that = this;
switch (_that) {
case _Pet():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pet value)?  $default,){
final _that = this;
switch (_that) {
case _Pet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', includeIfNull: false)@ApiUuidJsonConverter()  ApiUuid id, @JsonKey(name: 'name', includeIfNull: false)  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pet() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', includeIfNull: false)@ApiUuidJsonConverter()  ApiUuid id, @JsonKey(name: 'name', includeIfNull: false)  String name)  $default,) {final _that = this;
switch (_that) {
case _Pet():
return $default(_that.id,_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', includeIfNull: false)@ApiUuidJsonConverter()  ApiUuid id, @JsonKey(name: 'name', includeIfNull: false)  String name)?  $default,) {final _that = this;
switch (_that) {
case _Pet() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Pet extends Pet {
  const _Pet({@JsonKey(name: 'id', includeIfNull: false)@ApiUuidJsonConverter() required this.id, @JsonKey(name: 'name', includeIfNull: false) required this.name}): super._();
  factory _Pet.fromJson(Map<String, dynamic> json) => _$PetFromJson(json);

@override@JsonKey(name: 'id', includeIfNull: false)@ApiUuidJsonConverter() final  ApiUuid id;
@override@JsonKey(name: 'name', includeIfNull: false) final  String name;

/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetCopyWith<_Pet> get copyWith => __$PetCopyWithImpl<_Pet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pet&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);



}

/// @nodoc
abstract mixin class _$PetCopyWith<$Res> implements $PetCopyWith<$Res> {
  factory _$PetCopyWith(_Pet value, $Res Function(_Pet) _then) = __$PetCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', includeIfNull: false)@ApiUuidJsonConverter() ApiUuid id,@JsonKey(name: 'name', includeIfNull: false) String name
});




}
/// @nodoc
class __$PetCopyWithImpl<$Res>
    implements _$PetCopyWith<$Res> {
  __$PetCopyWithImpl(this._self, this._then);

  final _Pet _self;
  final $Res Function(_Pet) _then;

/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_Pet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ApiUuid,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PetReservation {

@JsonKey(name: 'reservedBy', includeIfNull: false) String get reservedBy;@JsonKey(name: 'until', includeIfNull: false) DateTime? get until;
/// Create a copy of PetReservation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetReservationCopyWith<PetReservation> get copyWith => _$PetReservationCopyWithImpl<PetReservation>(this as PetReservation, _$identity);

  /// Serializes this PetReservation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetReservation&&(identical(other.reservedBy, reservedBy) || other.reservedBy == reservedBy)&&(identical(other.until, until) || other.until == until));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reservedBy,until);



}

/// @nodoc
abstract mixin class $PetReservationCopyWith<$Res>  {
  factory $PetReservationCopyWith(PetReservation value, $Res Function(PetReservation) _then) = _$PetReservationCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'reservedBy', includeIfNull: false) String reservedBy,@JsonKey(name: 'until', includeIfNull: false) DateTime? until
});




}
/// @nodoc
class _$PetReservationCopyWithImpl<$Res>
    implements $PetReservationCopyWith<$Res> {
  _$PetReservationCopyWithImpl(this._self, this._then);

  final PetReservation _self;
  final $Res Function(PetReservation) _then;

/// Create a copy of PetReservation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reservedBy = null,Object? until = freezed,}) {
  return _then(_self.copyWith(
reservedBy: null == reservedBy ? _self.reservedBy : reservedBy // ignore: cast_nullable_to_non_nullable
as String,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PetReservation].
extension PetReservationPatterns on PetReservation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetReservation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetReservation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetReservation value)  $default,){
final _that = this;
switch (_that) {
case _PetReservation():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetReservation value)?  $default,){
final _that = this;
switch (_that) {
case _PetReservation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'reservedBy', includeIfNull: false)  String reservedBy, @JsonKey(name: 'until', includeIfNull: false)  DateTime? until)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetReservation() when $default != null:
return $default(_that.reservedBy,_that.until);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'reservedBy', includeIfNull: false)  String reservedBy, @JsonKey(name: 'until', includeIfNull: false)  DateTime? until)  $default,) {final _that = this;
switch (_that) {
case _PetReservation():
return $default(_that.reservedBy,_that.until);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'reservedBy', includeIfNull: false)  String reservedBy, @JsonKey(name: 'until', includeIfNull: false)  DateTime? until)?  $default,) {final _that = this;
switch (_that) {
case _PetReservation() when $default != null:
return $default(_that.reservedBy,_that.until);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetReservation extends PetReservation {
  const _PetReservation({@JsonKey(name: 'reservedBy', includeIfNull: false) required this.reservedBy, @JsonKey(name: 'until', includeIfNull: false) this.until}): super._();
  factory _PetReservation.fromJson(Map<String, dynamic> json) => _$PetReservationFromJson(json);

@override@JsonKey(name: 'reservedBy', includeIfNull: false) final  String reservedBy;
@override@JsonKey(name: 'until', includeIfNull: false) final  DateTime? until;

/// Create a copy of PetReservation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetReservationCopyWith<_PetReservation> get copyWith => __$PetReservationCopyWithImpl<_PetReservation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetReservationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetReservation&&(identical(other.reservedBy, reservedBy) || other.reservedBy == reservedBy)&&(identical(other.until, until) || other.until == until));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reservedBy,until);



}

/// @nodoc
abstract mixin class _$PetReservationCopyWith<$Res> implements $PetReservationCopyWith<$Res> {
  factory _$PetReservationCopyWith(_PetReservation value, $Res Function(_PetReservation) _then) = __$PetReservationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'reservedBy', includeIfNull: false) String reservedBy,@JsonKey(name: 'until', includeIfNull: false) DateTime? until
});




}
/// @nodoc
class __$PetReservationCopyWithImpl<$Res>
    implements _$PetReservationCopyWith<$Res> {
  __$PetReservationCopyWithImpl(this._self, this._then);

  final _PetReservation _self;
  final $Res Function(_PetReservation) _then;

/// Create a copy of PetReservation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reservedBy = null,Object? until = freezed,}) {
  return _then(_PetReservation(
reservedBy: null == reservedBy ? _self.reservedBy : reservedBy // ignore: cast_nullable_to_non_nullable
as String,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$NameInUseError {

@JsonKey(name: 'code', includeIfNull: false) NameInUseErrorCode get code;@JsonKey(name: 'message', required: true) String? get message;@JsonKey(name: 'arguments', includeIfNull: false) Pet get arguments;
/// Create a copy of NameInUseError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NameInUseErrorCopyWith<NameInUseError> get copyWith => _$NameInUseErrorCopyWithImpl<NameInUseError>(this as NameInUseError, _$identity);

  /// Serializes this NameInUseError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NameInUseError&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&(identical(other.arguments, arguments) || other.arguments == arguments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,message,arguments);



}

/// @nodoc
abstract mixin class $NameInUseErrorCopyWith<$Res>  {
  factory $NameInUseErrorCopyWith(NameInUseError value, $Res Function(NameInUseError) _then) = _$NameInUseErrorCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'code', includeIfNull: false) NameInUseErrorCode code,@JsonKey(name: 'message', required: true) String? message,@JsonKey(name: 'arguments', includeIfNull: false) Pet arguments
});


$PetCopyWith<$Res> get arguments;

}
/// @nodoc
class _$NameInUseErrorCopyWithImpl<$Res>
    implements $NameInUseErrorCopyWith<$Res> {
  _$NameInUseErrorCopyWithImpl(this._self, this._then);

  final NameInUseError _self;
  final $Res Function(NameInUseError) _then;

/// Create a copy of NameInUseError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = freezed,Object? arguments = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as NameInUseErrorCode,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,arguments: null == arguments ? _self.arguments : arguments // ignore: cast_nullable_to_non_nullable
as Pet,
  ));
}
/// Create a copy of NameInUseError
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetCopyWith<$Res> get arguments {
  
  return $PetCopyWith<$Res>(_self.arguments, (value) {
    return _then(_self.copyWith(arguments: value));
  });
}
}


/// Adds pattern-matching-related methods to [NameInUseError].
extension NameInUseErrorPatterns on NameInUseError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NameInUseError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NameInUseError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NameInUseError value)  $default,){
final _that = this;
switch (_that) {
case _NameInUseError():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NameInUseError value)?  $default,){
final _that = this;
switch (_that) {
case _NameInUseError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'code', includeIfNull: false)  NameInUseErrorCode code, @JsonKey(name: 'message', required: true)  String? message, @JsonKey(name: 'arguments', includeIfNull: false)  Pet arguments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NameInUseError() when $default != null:
return $default(_that.code,_that.message,_that.arguments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'code', includeIfNull: false)  NameInUseErrorCode code, @JsonKey(name: 'message', required: true)  String? message, @JsonKey(name: 'arguments', includeIfNull: false)  Pet arguments)  $default,) {final _that = this;
switch (_that) {
case _NameInUseError():
return $default(_that.code,_that.message,_that.arguments);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'code', includeIfNull: false)  NameInUseErrorCode code, @JsonKey(name: 'message', required: true)  String? message, @JsonKey(name: 'arguments', includeIfNull: false)  Pet arguments)?  $default,) {final _that = this;
switch (_that) {
case _NameInUseError() when $default != null:
return $default(_that.code,_that.message,_that.arguments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NameInUseError extends NameInUseError {
  const _NameInUseError({@JsonKey(name: 'code', includeIfNull: false) required this.code, @JsonKey(name: 'message', required: true) required this.message, @JsonKey(name: 'arguments', includeIfNull: false) required this.arguments}): super._();
  factory _NameInUseError.fromJson(Map<String, dynamic> json) => _$NameInUseErrorFromJson(json);

@override@JsonKey(name: 'code', includeIfNull: false) final  NameInUseErrorCode code;
@override@JsonKey(name: 'message', required: true) final  String? message;
@override@JsonKey(name: 'arguments', includeIfNull: false) final  Pet arguments;

/// Create a copy of NameInUseError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NameInUseErrorCopyWith<_NameInUseError> get copyWith => __$NameInUseErrorCopyWithImpl<_NameInUseError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NameInUseErrorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NameInUseError&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&(identical(other.arguments, arguments) || other.arguments == arguments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,message,arguments);



}

/// @nodoc
abstract mixin class _$NameInUseErrorCopyWith<$Res> implements $NameInUseErrorCopyWith<$Res> {
  factory _$NameInUseErrorCopyWith(_NameInUseError value, $Res Function(_NameInUseError) _then) = __$NameInUseErrorCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'code', includeIfNull: false) NameInUseErrorCode code,@JsonKey(name: 'message', required: true) String? message,@JsonKey(name: 'arguments', includeIfNull: false) Pet arguments
});


@override $PetCopyWith<$Res> get arguments;

}
/// @nodoc
class __$NameInUseErrorCopyWithImpl<$Res>
    implements _$NameInUseErrorCopyWith<$Res> {
  __$NameInUseErrorCopyWithImpl(this._self, this._then);

  final _NameInUseError _self;
  final $Res Function(_NameInUseError) _then;

/// Create a copy of NameInUseError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = freezed,Object? arguments = null,}) {
  return _then(_NameInUseError(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as NameInUseErrorCode,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,arguments: null == arguments ? _self.arguments : arguments // ignore: cast_nullable_to_non_nullable
as Pet,
  ));
}

/// Create a copy of NameInUseError
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetCopyWith<$Res> get arguments {
  
  return $PetCopyWith<$Res>(_self.arguments, (value) {
    return _then(_self.copyWith(arguments: value));
  });
}
}


/// @nodoc
mixin _$PetReservedError {

@JsonKey(name: 'code', includeIfNull: false) PetReservedErrorCode get code;@JsonKey(name: 'message') String? get message;@JsonKey(name: 'arguments', includeIfNull: false) PetReservation get arguments;
/// Create a copy of PetReservedError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetReservedErrorCopyWith<PetReservedError> get copyWith => _$PetReservedErrorCopyWithImpl<PetReservedError>(this as PetReservedError, _$identity);

  /// Serializes this PetReservedError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetReservedError&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&(identical(other.arguments, arguments) || other.arguments == arguments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,message,arguments);



}

/// @nodoc
abstract mixin class $PetReservedErrorCopyWith<$Res>  {
  factory $PetReservedErrorCopyWith(PetReservedError value, $Res Function(PetReservedError) _then) = _$PetReservedErrorCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'code', includeIfNull: false) PetReservedErrorCode code,@JsonKey(name: 'message') String? message,@JsonKey(name: 'arguments', includeIfNull: false) PetReservation arguments
});


$PetReservationCopyWith<$Res> get arguments;

}
/// @nodoc
class _$PetReservedErrorCopyWithImpl<$Res>
    implements $PetReservedErrorCopyWith<$Res> {
  _$PetReservedErrorCopyWithImpl(this._self, this._then);

  final PetReservedError _self;
  final $Res Function(PetReservedError) _then;

/// Create a copy of PetReservedError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = freezed,Object? arguments = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as PetReservedErrorCode,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,arguments: null == arguments ? _self.arguments : arguments // ignore: cast_nullable_to_non_nullable
as PetReservation,
  ));
}
/// Create a copy of PetReservedError
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetReservationCopyWith<$Res> get arguments {
  
  return $PetReservationCopyWith<$Res>(_self.arguments, (value) {
    return _then(_self.copyWith(arguments: value));
  });
}
}


/// Adds pattern-matching-related methods to [PetReservedError].
extension PetReservedErrorPatterns on PetReservedError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetReservedError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetReservedError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetReservedError value)  $default,){
final _that = this;
switch (_that) {
case _PetReservedError():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetReservedError value)?  $default,){
final _that = this;
switch (_that) {
case _PetReservedError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'code', includeIfNull: false)  PetReservedErrorCode code, @JsonKey(name: 'message')  String? message, @JsonKey(name: 'arguments', includeIfNull: false)  PetReservation arguments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetReservedError() when $default != null:
return $default(_that.code,_that.message,_that.arguments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'code', includeIfNull: false)  PetReservedErrorCode code, @JsonKey(name: 'message')  String? message, @JsonKey(name: 'arguments', includeIfNull: false)  PetReservation arguments)  $default,) {final _that = this;
switch (_that) {
case _PetReservedError():
return $default(_that.code,_that.message,_that.arguments);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'code', includeIfNull: false)  PetReservedErrorCode code, @JsonKey(name: 'message')  String? message, @JsonKey(name: 'arguments', includeIfNull: false)  PetReservation arguments)?  $default,) {final _that = this;
switch (_that) {
case _PetReservedError() when $default != null:
return $default(_that.code,_that.message,_that.arguments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetReservedError extends PetReservedError {
  const _PetReservedError({@JsonKey(name: 'code', includeIfNull: false) required this.code, @JsonKey(name: 'message') this.message, @JsonKey(name: 'arguments', includeIfNull: false) required this.arguments}): super._();
  factory _PetReservedError.fromJson(Map<String, dynamic> json) => _$PetReservedErrorFromJson(json);

@override@JsonKey(name: 'code', includeIfNull: false) final  PetReservedErrorCode code;
@override@JsonKey(name: 'message') final  String? message;
@override@JsonKey(name: 'arguments', includeIfNull: false) final  PetReservation arguments;

/// Create a copy of PetReservedError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetReservedErrorCopyWith<_PetReservedError> get copyWith => __$PetReservedErrorCopyWithImpl<_PetReservedError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetReservedErrorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetReservedError&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&(identical(other.arguments, arguments) || other.arguments == arguments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,message,arguments);



}

/// @nodoc
abstract mixin class _$PetReservedErrorCopyWith<$Res> implements $PetReservedErrorCopyWith<$Res> {
  factory _$PetReservedErrorCopyWith(_PetReservedError value, $Res Function(_PetReservedError) _then) = __$PetReservedErrorCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'code', includeIfNull: false) PetReservedErrorCode code,@JsonKey(name: 'message') String? message,@JsonKey(name: 'arguments', includeIfNull: false) PetReservation arguments
});


@override $PetReservationCopyWith<$Res> get arguments;

}
/// @nodoc
class __$PetReservedErrorCopyWithImpl<$Res>
    implements _$PetReservedErrorCopyWith<$Res> {
  __$PetReservedErrorCopyWithImpl(this._self, this._then);

  final _PetReservedError _self;
  final $Res Function(_PetReservedError) _then;

/// Create a copy of PetReservedError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = freezed,Object? arguments = null,}) {
  return _then(_PetReservedError(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as PetReservedErrorCode,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,arguments: null == arguments ? _self.arguments : arguments // ignore: cast_nullable_to_non_nullable
as PetReservation,
  ));
}

/// Create a copy of PetReservedError
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetReservationCopyWith<$Res> get arguments {
  
  return $PetReservationCopyWith<$Res>(_self.arguments, (value) {
    return _then(_self.copyWith(arguments: value));
  });
}
}

Animal _$AnimalFromJson(
  Map<String, dynamic> json
) {
        switch (json['animalType']) {
                  case 'cat':
          return AnimalCat2.fromJson(
            json
          );
                case 'kitten':
          return AnimalKitten.fromJson(
            json
          );
                case 'Dog':
          return AnimalDog.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'animalType',
  'Animal',
  'Invalid union type "${json['animalType']}"!'
);
        }
      
}

/// @nodoc
mixin _$Animal {



  /// Serializes this Animal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Animal);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;



}

/// @nodoc
class $AnimalCopyWith<$Res>  {
$AnimalCopyWith(Animal _, $Res Function(Animal) __);
}


/// Adds pattern-matching-related methods to [Animal].
extension AnimalPatterns on Animal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AnimalCat2 value)?  cat,TResult Function( AnimalKitten value)?  kitten,TResult Function( AnimalDog value)?  dog,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AnimalCat2() when cat != null:
return cat(_that);case AnimalKitten() when kitten != null:
return kitten(_that);case AnimalDog() when dog != null:
return dog(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AnimalCat2 value)  cat,required TResult Function( AnimalKitten value)  kitten,required TResult Function( AnimalDog value)  dog,}){
final _that = this;
switch (_that) {
case AnimalCat2():
return cat(_that);case AnimalKitten():
return kitten(_that);case AnimalDog():
return dog(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AnimalCat2 value)?  cat,TResult? Function( AnimalKitten value)?  kitten,TResult? Function( AnimalDog value)?  dog,}){
final _that = this;
switch (_that) {
case AnimalCat2() when cat != null:
return cat(_that);case AnimalKitten() when kitten != null:
return kitten(_that);case AnimalDog() when dog != null:
return dog(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function(@JsonKey(name: 'lives', includeIfNull: false)  int lives)?  cat,TResult Function(@JsonKey(name: 'lives', includeIfNull: false)  int lives)?  kitten,TResult Function(@JsonKey(name: 'name', includeIfNull: false)  String name)?  dog,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AnimalCat2() when cat != null:
return cat(_that.lives);case AnimalKitten() when kitten != null:
return kitten(_that.lives);case AnimalDog() when dog != null:
return dog(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function(@JsonKey(name: 'lives', includeIfNull: false)  int lives)  cat,required TResult Function(@JsonKey(name: 'lives', includeIfNull: false)  int lives)  kitten,required TResult Function(@JsonKey(name: 'name', includeIfNull: false)  String name)  dog,}) {final _that = this;
switch (_that) {
case AnimalCat2():
return cat(_that.lives);case AnimalKitten():
return kitten(_that.lives);case AnimalDog():
return dog(_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function(@JsonKey(name: 'lives', includeIfNull: false)  int lives)?  cat,TResult? Function(@JsonKey(name: 'lives', includeIfNull: false)  int lives)?  kitten,TResult? Function(@JsonKey(name: 'name', includeIfNull: false)  String name)?  dog,}) {final _that = this;
switch (_that) {
case AnimalCat2() when cat != null:
return cat(_that.lives);case AnimalKitten() when kitten != null:
return kitten(_that.lives);case AnimalDog() when dog != null:
return dog(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class AnimalCat2 extends Animal {
  const AnimalCat2({@JsonKey(name: 'lives', includeIfNull: false) this.lives = 9, final  String? $type}): $type = $type ?? 'cat',super._();
  factory AnimalCat2.fromJson(Map<String, dynamic> json) => _$AnimalCat2FromJson(json);

@JsonKey(name: 'lives', includeIfNull: false) final  int lives;

@JsonKey(name: 'animalType')
final String $type;


/// Create a copy of Animal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimalCat2CopyWith<AnimalCat2> get copyWith => _$AnimalCat2CopyWithImpl<AnimalCat2>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimalCat2ToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimalCat2&&(identical(other.lives, lives) || other.lives == lives));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lives);



}

/// @nodoc
abstract mixin class $AnimalCat2CopyWith<$Res> implements $AnimalCopyWith<$Res> {
  factory $AnimalCat2CopyWith(AnimalCat2 value, $Res Function(AnimalCat2) _then) = _$AnimalCat2CopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'lives', includeIfNull: false) int lives
});




}
/// @nodoc
class _$AnimalCat2CopyWithImpl<$Res>
    implements $AnimalCat2CopyWith<$Res> {
  _$AnimalCat2CopyWithImpl(this._self, this._then);

  final AnimalCat2 _self;
  final $Res Function(AnimalCat2) _then;

/// Create a copy of Animal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lives = null,}) {
  return _then(AnimalCat2(
lives: null == lives ? _self.lives : lives // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AnimalKitten extends Animal {
  const AnimalKitten({@JsonKey(name: 'lives', includeIfNull: false) this.lives = 9, final  String? $type}): $type = $type ?? 'kitten',super._();
  factory AnimalKitten.fromJson(Map<String, dynamic> json) => _$AnimalKittenFromJson(json);

@JsonKey(name: 'lives', includeIfNull: false) final  int lives;

@JsonKey(name: 'animalType')
final String $type;


/// Create a copy of Animal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimalKittenCopyWith<AnimalKitten> get copyWith => _$AnimalKittenCopyWithImpl<AnimalKitten>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimalKittenToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimalKitten&&(identical(other.lives, lives) || other.lives == lives));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lives);



}

/// @nodoc
abstract mixin class $AnimalKittenCopyWith<$Res> implements $AnimalCopyWith<$Res> {
  factory $AnimalKittenCopyWith(AnimalKitten value, $Res Function(AnimalKitten) _then) = _$AnimalKittenCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'lives', includeIfNull: false) int lives
});




}
/// @nodoc
class _$AnimalKittenCopyWithImpl<$Res>
    implements $AnimalKittenCopyWith<$Res> {
  _$AnimalKittenCopyWithImpl(this._self, this._then);

  final AnimalKitten _self;
  final $Res Function(AnimalKitten) _then;

/// Create a copy of Animal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lives = null,}) {
  return _then(AnimalKitten(
lives: null == lives ? _self.lives : lives // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AnimalDog extends Animal {
  const AnimalDog({@JsonKey(name: 'name', includeIfNull: false) required this.name, final  String? $type}): $type = $type ?? 'Dog',super._();
  factory AnimalDog.fromJson(Map<String, dynamic> json) => _$AnimalDogFromJson(json);

@JsonKey(name: 'name', includeIfNull: false) final  String name;

@JsonKey(name: 'animalType')
final String $type;


/// Create a copy of Animal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimalDogCopyWith<AnimalDog> get copyWith => _$AnimalDogCopyWithImpl<AnimalDog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimalDogToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimalDog&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name);



}

/// @nodoc
abstract mixin class $AnimalDogCopyWith<$Res> implements $AnimalCopyWith<$Res> {
  factory $AnimalDogCopyWith(AnimalDog value, $Res Function(AnimalDog) _then) = _$AnimalDogCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name', includeIfNull: false) String name
});




}
/// @nodoc
class _$AnimalDogCopyWithImpl<$Res>
    implements $AnimalDogCopyWith<$Res> {
  _$AnimalDogCopyWithImpl(this._self, this._then);

  final AnimalDog _self;
  final $Res Function(AnimalDog) _then;

/// Create a copy of Animal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(AnimalDog(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AnimalCat {

@JsonKey(name: 'animalType', includeIfNull: false) AnimalCatAnimalType get animalType;@JsonKey(name: 'lives', includeIfNull: false) int get lives;
/// Create a copy of AnimalCat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimalCatCopyWith<AnimalCat> get copyWith => _$AnimalCatCopyWithImpl<AnimalCat>(this as AnimalCat, _$identity);

  /// Serializes this AnimalCat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimalCat&&(identical(other.animalType, animalType) || other.animalType == animalType)&&(identical(other.lives, lives) || other.lives == lives));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,animalType,lives);



}

/// @nodoc
abstract mixin class $AnimalCatCopyWith<$Res>  {
  factory $AnimalCatCopyWith(AnimalCat value, $Res Function(AnimalCat) _then) = _$AnimalCatCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'animalType', includeIfNull: false) AnimalCatAnimalType animalType,@JsonKey(name: 'lives', includeIfNull: false) int lives
});




}
/// @nodoc
class _$AnimalCatCopyWithImpl<$Res>
    implements $AnimalCatCopyWith<$Res> {
  _$AnimalCatCopyWithImpl(this._self, this._then);

  final AnimalCat _self;
  final $Res Function(AnimalCat) _then;

/// Create a copy of AnimalCat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? animalType = null,Object? lives = null,}) {
  return _then(_self.copyWith(
animalType: null == animalType ? _self.animalType : animalType // ignore: cast_nullable_to_non_nullable
as AnimalCatAnimalType,lives: null == lives ? _self.lives : lives // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AnimalCat].
extension AnimalCatPatterns on AnimalCat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnimalCat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnimalCat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnimalCat value)  $default,){
final _that = this;
switch (_that) {
case _AnimalCat():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnimalCat value)?  $default,){
final _that = this;
switch (_that) {
case _AnimalCat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'animalType', includeIfNull: false)  AnimalCatAnimalType animalType, @JsonKey(name: 'lives', includeIfNull: false)  int lives)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnimalCat() when $default != null:
return $default(_that.animalType,_that.lives);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'animalType', includeIfNull: false)  AnimalCatAnimalType animalType, @JsonKey(name: 'lives', includeIfNull: false)  int lives)  $default,) {final _that = this;
switch (_that) {
case _AnimalCat():
return $default(_that.animalType,_that.lives);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'animalType', includeIfNull: false)  AnimalCatAnimalType animalType, @JsonKey(name: 'lives', includeIfNull: false)  int lives)?  $default,) {final _that = this;
switch (_that) {
case _AnimalCat() when $default != null:
return $default(_that.animalType,_that.lives);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnimalCat extends AnimalCat {
  const _AnimalCat({@JsonKey(name: 'animalType', includeIfNull: false) required this.animalType, @JsonKey(name: 'lives', includeIfNull: false) this.lives = 9}): super._();
  factory _AnimalCat.fromJson(Map<String, dynamic> json) => _$AnimalCatFromJson(json);

@override@JsonKey(name: 'animalType', includeIfNull: false) final  AnimalCatAnimalType animalType;
@override@JsonKey(name: 'lives', includeIfNull: false) final  int lives;

/// Create a copy of AnimalCat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnimalCatCopyWith<_AnimalCat> get copyWith => __$AnimalCatCopyWithImpl<_AnimalCat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimalCatToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimalCat&&(identical(other.animalType, animalType) || other.animalType == animalType)&&(identical(other.lives, lives) || other.lives == lives));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,animalType,lives);



}

/// @nodoc
abstract mixin class _$AnimalCatCopyWith<$Res> implements $AnimalCatCopyWith<$Res> {
  factory _$AnimalCatCopyWith(_AnimalCat value, $Res Function(_AnimalCat) _then) = __$AnimalCatCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'animalType', includeIfNull: false) AnimalCatAnimalType animalType,@JsonKey(name: 'lives', includeIfNull: false) int lives
});




}
/// @nodoc
class __$AnimalCatCopyWithImpl<$Res>
    implements _$AnimalCatCopyWith<$Res> {
  __$AnimalCatCopyWithImpl(this._self, this._then);

  final _AnimalCat _self;
  final $Res Function(_AnimalCat) _then;

/// Create a copy of AnimalCat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? animalType = null,Object? lives = null,}) {
  return _then(_AnimalCat(
animalType: null == animalType ? _self.animalType : animalType // ignore: cast_nullable_to_non_nullable
as AnimalCatAnimalType,lives: null == lives ? _self.lives : lives // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Dog {

@JsonKey(name: 'animalType', includeIfNull: false) String get animalType;@JsonKey(name: 'name', includeIfNull: false) String get name;
/// Create a copy of Dog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DogCopyWith<Dog> get copyWith => _$DogCopyWithImpl<Dog>(this as Dog, _$identity);

  /// Serializes this Dog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Dog&&(identical(other.animalType, animalType) || other.animalType == animalType)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,animalType,name);



}

/// @nodoc
abstract mixin class $DogCopyWith<$Res>  {
  factory $DogCopyWith(Dog value, $Res Function(Dog) _then) = _$DogCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'animalType', includeIfNull: false) String animalType,@JsonKey(name: 'name', includeIfNull: false) String name
});




}
/// @nodoc
class _$DogCopyWithImpl<$Res>
    implements $DogCopyWith<$Res> {
  _$DogCopyWithImpl(this._self, this._then);

  final Dog _self;
  final $Res Function(Dog) _then;

/// Create a copy of Dog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? animalType = null,Object? name = null,}) {
  return _then(_self.copyWith(
animalType: null == animalType ? _self.animalType : animalType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Dog].
extension DogPatterns on Dog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Dog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Dog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Dog value)  $default,){
final _that = this;
switch (_that) {
case _Dog():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Dog value)?  $default,){
final _that = this;
switch (_that) {
case _Dog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'animalType', includeIfNull: false)  String animalType, @JsonKey(name: 'name', includeIfNull: false)  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Dog() when $default != null:
return $default(_that.animalType,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'animalType', includeIfNull: false)  String animalType, @JsonKey(name: 'name', includeIfNull: false)  String name)  $default,) {final _that = this;
switch (_that) {
case _Dog():
return $default(_that.animalType,_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'animalType', includeIfNull: false)  String animalType, @JsonKey(name: 'name', includeIfNull: false)  String name)?  $default,) {final _that = this;
switch (_that) {
case _Dog() when $default != null:
return $default(_that.animalType,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Dog extends Dog {
  const _Dog({@JsonKey(name: 'animalType', includeIfNull: false) required this.animalType, @JsonKey(name: 'name', includeIfNull: false) required this.name}): super._();
  factory _Dog.fromJson(Map<String, dynamic> json) => _$DogFromJson(json);

@override@JsonKey(name: 'animalType', includeIfNull: false) final  String animalType;
@override@JsonKey(name: 'name', includeIfNull: false) final  String name;

/// Create a copy of Dog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DogCopyWith<_Dog> get copyWith => __$DogCopyWithImpl<_Dog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DogToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Dog&&(identical(other.animalType, animalType) || other.animalType == animalType)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,animalType,name);



}

/// @nodoc
abstract mixin class _$DogCopyWith<$Res> implements $DogCopyWith<$Res> {
  factory _$DogCopyWith(_Dog value, $Res Function(_Dog) _then) = __$DogCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'animalType', includeIfNull: false) String animalType,@JsonKey(name: 'name', includeIfNull: false) String name
});




}
/// @nodoc
class __$DogCopyWithImpl<$Res>
    implements _$DogCopyWith<$Res> {
  __$DogCopyWithImpl(this._self, this._then);

  final _Dog _self;
  final $Res Function(_Dog) _then;

/// Create a copy of Dog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? animalType = null,Object? name = null,}) {
  return _then(_Dog(
animalType: null == animalType ? _self.animalType : animalType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

UpdatePetResponseBody409 _$UpdatePetResponseBody409FromJson(
  Map<String, dynamic> json
) {
        switch (json['code']) {
                  case 'name-in-use':
          return UpdatePetResponseBody409NameInUse.fromJson(
            json
          );
                case 'pet-reserved':
          return UpdatePetResponseBody409PetReserved.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'code',
  'UpdatePetResponseBody409',
  'Invalid union type "${json['code']}"!'
);
        }
      
}

/// @nodoc
mixin _$UpdatePetResponseBody409 {

@JsonKey(name: 'message', required: true)@JsonKey(name: 'message') String? get message;@JsonKey(name: 'arguments', includeIfNull: false) OpenApiContent get arguments;
/// Create a copy of UpdatePetResponseBody409
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdatePetResponseBody409CopyWith<UpdatePetResponseBody409> get copyWith => _$UpdatePetResponseBody409CopyWithImpl<UpdatePetResponseBody409>(this as UpdatePetResponseBody409, _$identity);

  /// Serializes this UpdatePetResponseBody409 to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatePetResponseBody409&&(identical(other.message, message) || other.message == message)&&(identical(other.arguments, arguments) || other.arguments == arguments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,arguments);



}

/// @nodoc
abstract mixin class $UpdatePetResponseBody409CopyWith<$Res>  {
  factory $UpdatePetResponseBody409CopyWith(UpdatePetResponseBody409 value, $Res Function(UpdatePetResponseBody409) _then) = _$UpdatePetResponseBody409CopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'message', required: true) String? message
});




}
/// @nodoc
class _$UpdatePetResponseBody409CopyWithImpl<$Res>
    implements $UpdatePetResponseBody409CopyWith<$Res> {
  _$UpdatePetResponseBody409CopyWithImpl(this._self, this._then);

  final UpdatePetResponseBody409 _self;
  final $Res Function(UpdatePetResponseBody409) _then;

/// Create a copy of UpdatePetResponseBody409
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = freezed,}) {
  return _then(_self.copyWith(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdatePetResponseBody409].
extension UpdatePetResponseBody409Patterns on UpdatePetResponseBody409 {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UpdatePetResponseBody409NameInUse value)?  nameInUse,TResult Function( UpdatePetResponseBody409PetReserved value)?  petReserved,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UpdatePetResponseBody409NameInUse() when nameInUse != null:
return nameInUse(_that);case UpdatePetResponseBody409PetReserved() when petReserved != null:
return petReserved(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UpdatePetResponseBody409NameInUse value)  nameInUse,required TResult Function( UpdatePetResponseBody409PetReserved value)  petReserved,}){
final _that = this;
switch (_that) {
case UpdatePetResponseBody409NameInUse():
return nameInUse(_that);case UpdatePetResponseBody409PetReserved():
return petReserved(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UpdatePetResponseBody409NameInUse value)?  nameInUse,TResult? Function( UpdatePetResponseBody409PetReserved value)?  petReserved,}){
final _that = this;
switch (_that) {
case UpdatePetResponseBody409NameInUse() when nameInUse != null:
return nameInUse(_that);case UpdatePetResponseBody409PetReserved() when petReserved != null:
return petReserved(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function(@JsonKey(name: 'message', required: true)  String? message, @JsonKey(name: 'arguments', includeIfNull: false)  Pet arguments)?  nameInUse,TResult Function(@JsonKey(name: 'message')  String? message, @JsonKey(name: 'arguments', includeIfNull: false)  PetReservation arguments)?  petReserved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UpdatePetResponseBody409NameInUse() when nameInUse != null:
return nameInUse(_that.message,_that.arguments);case UpdatePetResponseBody409PetReserved() when petReserved != null:
return petReserved(_that.message,_that.arguments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function(@JsonKey(name: 'message', required: true)  String? message, @JsonKey(name: 'arguments', includeIfNull: false)  Pet arguments)  nameInUse,required TResult Function(@JsonKey(name: 'message')  String? message, @JsonKey(name: 'arguments', includeIfNull: false)  PetReservation arguments)  petReserved,}) {final _that = this;
switch (_that) {
case UpdatePetResponseBody409NameInUse():
return nameInUse(_that.message,_that.arguments);case UpdatePetResponseBody409PetReserved():
return petReserved(_that.message,_that.arguments);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function(@JsonKey(name: 'message', required: true)  String? message, @JsonKey(name: 'arguments', includeIfNull: false)  Pet arguments)?  nameInUse,TResult? Function(@JsonKey(name: 'message')  String? message, @JsonKey(name: 'arguments', includeIfNull: false)  PetReservation arguments)?  petReserved,}) {final _that = this;
switch (_that) {
case UpdatePetResponseBody409NameInUse() when nameInUse != null:
return nameInUse(_that.message,_that.arguments);case UpdatePetResponseBody409PetReserved() when petReserved != null:
return petReserved(_that.message,_that.arguments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class UpdatePetResponseBody409NameInUse extends UpdatePetResponseBody409 {
  const UpdatePetResponseBody409NameInUse({@JsonKey(name: 'message', required: true) required this.message, @JsonKey(name: 'arguments', includeIfNull: false) required this.arguments, final  String? $type}): $type = $type ?? 'name-in-use',super._();
  factory UpdatePetResponseBody409NameInUse.fromJson(Map<String, dynamic> json) => _$UpdatePetResponseBody409NameInUseFromJson(json);

@override@JsonKey(name: 'message', required: true) final  String? message;
@override@JsonKey(name: 'arguments', includeIfNull: false) final  Pet arguments;

@JsonKey(name: 'code')
final String $type;


/// Create a copy of UpdatePetResponseBody409
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdatePetResponseBody409NameInUseCopyWith<UpdatePetResponseBody409NameInUse> get copyWith => _$UpdatePetResponseBody409NameInUseCopyWithImpl<UpdatePetResponseBody409NameInUse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdatePetResponseBody409NameInUseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatePetResponseBody409NameInUse&&(identical(other.message, message) || other.message == message)&&(identical(other.arguments, arguments) || other.arguments == arguments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,arguments);



}

/// @nodoc
abstract mixin class $UpdatePetResponseBody409NameInUseCopyWith<$Res> implements $UpdatePetResponseBody409CopyWith<$Res> {
  factory $UpdatePetResponseBody409NameInUseCopyWith(UpdatePetResponseBody409NameInUse value, $Res Function(UpdatePetResponseBody409NameInUse) _then) = _$UpdatePetResponseBody409NameInUseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'message', required: true) String? message,@JsonKey(name: 'arguments', includeIfNull: false) Pet arguments
});


$PetCopyWith<$Res> get arguments;

}
/// @nodoc
class _$UpdatePetResponseBody409NameInUseCopyWithImpl<$Res>
    implements $UpdatePetResponseBody409NameInUseCopyWith<$Res> {
  _$UpdatePetResponseBody409NameInUseCopyWithImpl(this._self, this._then);

  final UpdatePetResponseBody409NameInUse _self;
  final $Res Function(UpdatePetResponseBody409NameInUse) _then;

/// Create a copy of UpdatePetResponseBody409
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = freezed,Object? arguments = null,}) {
  return _then(UpdatePetResponseBody409NameInUse(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,arguments: null == arguments ? _self.arguments : arguments // ignore: cast_nullable_to_non_nullable
as Pet,
  ));
}

/// Create a copy of UpdatePetResponseBody409
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetCopyWith<$Res> get arguments {
  
  return $PetCopyWith<$Res>(_self.arguments, (value) {
    return _then(_self.copyWith(arguments: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class UpdatePetResponseBody409PetReserved extends UpdatePetResponseBody409 {
  const UpdatePetResponseBody409PetReserved({@JsonKey(name: 'message') this.message, @JsonKey(name: 'arguments', includeIfNull: false) required this.arguments, final  String? $type}): $type = $type ?? 'pet-reserved',super._();
  factory UpdatePetResponseBody409PetReserved.fromJson(Map<String, dynamic> json) => _$UpdatePetResponseBody409PetReservedFromJson(json);

@override@JsonKey(name: 'message') final  String? message;
@override@JsonKey(name: 'arguments', includeIfNull: false) final  PetReservation arguments;

@JsonKey(name: 'code')
final String $type;


/// Create a copy of UpdatePetResponseBody409
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdatePetResponseBody409PetReservedCopyWith<UpdatePetResponseBody409PetReserved> get copyWith => _$UpdatePetResponseBody409PetReservedCopyWithImpl<UpdatePetResponseBody409PetReserved>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdatePetResponseBody409PetReservedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatePetResponseBody409PetReserved&&(identical(other.message, message) || other.message == message)&&(identical(other.arguments, arguments) || other.arguments == arguments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,arguments);



}

/// @nodoc
abstract mixin class $UpdatePetResponseBody409PetReservedCopyWith<$Res> implements $UpdatePetResponseBody409CopyWith<$Res> {
  factory $UpdatePetResponseBody409PetReservedCopyWith(UpdatePetResponseBody409PetReserved value, $Res Function(UpdatePetResponseBody409PetReserved) _then) = _$UpdatePetResponseBody409PetReservedCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'message') String? message,@JsonKey(name: 'arguments', includeIfNull: false) PetReservation arguments
});


$PetReservationCopyWith<$Res> get arguments;

}
/// @nodoc
class _$UpdatePetResponseBody409PetReservedCopyWithImpl<$Res>
    implements $UpdatePetResponseBody409PetReservedCopyWith<$Res> {
  _$UpdatePetResponseBody409PetReservedCopyWithImpl(this._self, this._then);

  final UpdatePetResponseBody409PetReserved _self;
  final $Res Function(UpdatePetResponseBody409PetReserved) _then;

/// Create a copy of UpdatePetResponseBody409
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = freezed,Object? arguments = null,}) {
  return _then(UpdatePetResponseBody409PetReserved(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,arguments: null == arguments ? _self.arguments : arguments // ignore: cast_nullable_to_non_nullable
as PetReservation,
  ));
}

/// Create a copy of UpdatePetResponseBody409
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetReservationCopyWith<$Res> get arguments {
  
  return $PetReservationCopyWith<$Res>(_self.arguments, (value) {
    return _then(_self.copyWith(arguments: value));
  });
}
}

// dart format on
