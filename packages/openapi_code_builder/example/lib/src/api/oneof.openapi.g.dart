// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'oneof.openapi.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OpenAnimal _$OpenAnimalFromJson(Map<String, dynamic> json) => OpenAnimal();

Map<String, dynamic> _$OpenAnimalToJson(OpenAnimal instance) =>
    <String, dynamic>{};

_Pet _$PetFromJson(Map<String, dynamic> json) => _Pet(
  id: const ApiUuidJsonConverter().fromJson(json['id'] as String),
  name: json['name'] as String,
);

Map<String, dynamic> _$PetToJson(_Pet instance) => <String, dynamic>{
  'id': const ApiUuidJsonConverter().toJson(instance.id),
  'name': instance.name,
};

_PetReservation _$PetReservationFromJson(Map<String, dynamic> json) =>
    _PetReservation(
      reservedBy: json['reservedBy'] as String,
      until: json['until'] == null
          ? null
          : DateTime.parse(json['until'] as String),
    );

Map<String, dynamic> _$PetReservationToJson(_PetReservation instance) =>
    <String, dynamic>{
      'reservedBy': instance.reservedBy,
      'until': ?instance.until?.toIso8601String(),
    };

_NameInUseError _$NameInUseErrorFromJson(Map<String, dynamic> json) {
  $checkKeys(json, requiredKeys: const ['message']);
  return _NameInUseError(
    code: $enumDecode(_$NameInUseErrorCodeEnumMap, json['code']),
    message: json['message'] as String?,
    arguments: Pet.fromJson(json['arguments'] as Map<String, dynamic>),
  );
}

Map<String, dynamic> _$NameInUseErrorToJson(_NameInUseError instance) =>
    <String, dynamic>{
      'code': _$NameInUseErrorCodeEnumMap[instance.code]!,
      'message': instance.message,
      'arguments': instance.arguments,
    };

const _$NameInUseErrorCodeEnumMap = {
  NameInUseErrorCode.nameInUse: 'name-in-use',
};

_PetReservedError _$PetReservedErrorFromJson(Map<String, dynamic> json) =>
    _PetReservedError(
      code: $enumDecode(_$PetReservedErrorCodeEnumMap, json['code']),
      message: json['message'] as String?,
      arguments: PetReservation.fromJson(
        json['arguments'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$PetReservedErrorToJson(_PetReservedError instance) =>
    <String, dynamic>{
      'code': _$PetReservedErrorCodeEnumMap[instance.code]!,
      'message': instance.message,
      'arguments': instance.arguments,
    };

const _$PetReservedErrorCodeEnumMap = {
  PetReservedErrorCode.petReserved: 'pet-reserved',
};

AnimalCat2 _$AnimalCat2FromJson(Map<String, dynamic> json) => AnimalCat2(
  lives: (json['lives'] as num?)?.toInt() ?? 9,
  $type: json['animalType'] as String?,
);

Map<String, dynamic> _$AnimalCat2ToJson(AnimalCat2 instance) =>
    <String, dynamic>{'lives': instance.lives, 'animalType': instance.$type};

AnimalKitten _$AnimalKittenFromJson(Map<String, dynamic> json) => AnimalKitten(
  lives: (json['lives'] as num?)?.toInt() ?? 9,
  $type: json['animalType'] as String?,
);

Map<String, dynamic> _$AnimalKittenToJson(AnimalKitten instance) =>
    <String, dynamic>{'lives': instance.lives, 'animalType': instance.$type};

AnimalDog _$AnimalDogFromJson(Map<String, dynamic> json) => AnimalDog(
  name: json['name'] as String,
  $type: json['animalType'] as String?,
);

Map<String, dynamic> _$AnimalDogToJson(AnimalDog instance) => <String, dynamic>{
  'name': instance.name,
  'animalType': instance.$type,
};

_AnimalCat _$AnimalCatFromJson(Map<String, dynamic> json) => _AnimalCat(
  animalType: $enumDecode(_$AnimalCatAnimalTypeEnumMap, json['animalType']),
  lives: (json['lives'] as num?)?.toInt() ?? 9,
);

Map<String, dynamic> _$AnimalCatToJson(_AnimalCat instance) =>
    <String, dynamic>{
      'animalType': _$AnimalCatAnimalTypeEnumMap[instance.animalType]!,
      'lives': instance.lives,
    };

const _$AnimalCatAnimalTypeEnumMap = {
  AnimalCatAnimalType.cat: 'cat',
  AnimalCatAnimalType.kitten: 'kitten',
};

_Dog _$DogFromJson(Map<String, dynamic> json) => _Dog(
  animalType: json['animalType'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$DogToJson(_Dog instance) => <String, dynamic>{
  'animalType': instance.animalType,
  'name': instance.name,
};

UpdatePetResponseBody409NameInUse _$UpdatePetResponseBody409NameInUseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, requiredKeys: const ['message']);
  return UpdatePetResponseBody409NameInUse(
    message: json['message'] as String?,
    arguments: Pet.fromJson(json['arguments'] as Map<String, dynamic>),
    $type: json['code'] as String?,
  );
}

Map<String, dynamic> _$UpdatePetResponseBody409NameInUseToJson(
  UpdatePetResponseBody409NameInUse instance,
) => <String, dynamic>{
  'message': instance.message,
  'arguments': instance.arguments,
  'code': instance.$type,
};

UpdatePetResponseBody409PetReserved
_$UpdatePetResponseBody409PetReservedFromJson(Map<String, dynamic> json) =>
    UpdatePetResponseBody409PetReserved(
      message: json['message'] as String?,
      arguments: PetReservation.fromJson(
        json['arguments'] as Map<String, dynamic>,
      ),
      $type: json['code'] as String?,
    );

Map<String, dynamic> _$UpdatePetResponseBody409PetReservedToJson(
  UpdatePetResponseBody409PetReserved instance,
) => <String, dynamic>{
  'message': instance.message,
  'arguments': instance.arguments,
  'code': instance.$type,
};
