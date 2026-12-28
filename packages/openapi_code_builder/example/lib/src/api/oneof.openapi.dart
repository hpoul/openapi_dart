// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: prefer_initializing_formals, library_private_types_in_public_api, annotate_overrides, sort_unnamed_constructors_first, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:openapi_base/openapi_base.dart';
part 'oneof.openapi.g.dart';
part 'oneof.openapi.freezed.dart';

@freezed
sealed class Pet with _$Pet implements OpenApiContent {
  const Pet._();

  const factory Pet({
    @JsonKey(name: 'id', includeIfNull: false)
    @ApiUuidJsonConverter()
    required ApiUuid id,
    @JsonKey(name: 'name', includeIfNull: false) required String name,
  }) = _Pet;

  factory Pet.fromJson(Map<String, dynamic> jsonMap) => _$PetFromJson(jsonMap);

  @override
  String toString() => toJson().toString();
}

@freezed
sealed class PetReservation with _$PetReservation implements OpenApiContent {
  const PetReservation._();

  const factory PetReservation({
    @JsonKey(name: 'reservedBy', includeIfNull: false)
    required String reservedBy,
    @JsonKey(name: 'until', includeIfNull: false) DateTime? until,
  }) = _PetReservation;

  factory PetReservation.fromJson(Map<String, dynamic> jsonMap) =>
      _$PetReservationFromJson(jsonMap);

  @override
  String toString() => toJson().toString();
}

@JsonEnum(alwaysCreate: true)
enum NameInUseErrorCode {
  @JsonValue('name-in-use')
  nameInUse,
}

extension NameInUseErrorCodeExt on NameInUseErrorCode {
  static NameInUseErrorCode fromName(String name) {
    return $enumDecode(_$NameInUseErrorCodeEnumMap, name);
  }

  String get jsonValue =>
      _$NameInUseErrorCodeEnumMap[this] ??
      (() => throw StateError('Invalid enum.'))();
}

/// Another pet has the name already.
@freezed
sealed class NameInUseError with _$NameInUseError implements OpenApiContent {
  const NameInUseError._();

  const factory NameInUseError({
    @JsonKey(name: 'code', includeIfNull: false)
    required NameInUseErrorCode code,
    @JsonKey(name: 'message', required: true) required String? message,
    @JsonKey(name: 'arguments', includeIfNull: false) required Pet arguments,
  }) = _NameInUseError;

  factory NameInUseError.fromJson(Map<String, dynamic> jsonMap) =>
      _$NameInUseErrorFromJson(jsonMap);

  @override
  String toString() => toJson().toString();
}

@JsonEnum(alwaysCreate: true)
enum PetReservedErrorCode {
  @JsonValue('pet-reserved')
  petReserved,
}

extension PetReservedErrorCodeExt on PetReservedErrorCode {
  static PetReservedErrorCode fromName(String name) {
    return $enumDecode(_$PetReservedErrorCodeEnumMap, name);
  }

  String get jsonValue =>
      _$PetReservedErrorCodeEnumMap[this] ??
      (() => throw StateError('Invalid enum.'))();
}

/// The pet is reserved.
@freezed
sealed class PetReservedError
    with _$PetReservedError
    implements OpenApiContent {
  const PetReservedError._();

  const factory PetReservedError({
    @JsonKey(name: 'code', includeIfNull: false)
    required PetReservedErrorCode code,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'arguments', includeIfNull: false)
    required PetReservation arguments,
  }) = _PetReservedError;

  factory PetReservedError.fromJson(Map<String, dynamic> jsonMap) =>
      _$PetReservedErrorFromJson(jsonMap);

  @override
  String toString() => toJson().toString();
}

/// Both cat and kitten map to AnimalCat. Dog uses the schema name.
@Freezed(unionKey: 'animalType')
sealed class Animal with _$Animal implements OpenApiContent {
  const Animal._();

  @FreezedUnionValue('cat')
  const factory Animal.cat({
    @JsonKey(name: 'lives', includeIfNull: false) @Default(9) int lives,
  }) = AnimalCat2;

  @FreezedUnionValue('kitten')
  const factory Animal.kitten({
    @JsonKey(name: 'lives', includeIfNull: false) @Default(9) int lives,
  }) = AnimalKitten;

  @FreezedUnionValue('Dog')
  const factory Animal.dog({
    @JsonKey(name: 'name', includeIfNull: false) required String name,
  }) = AnimalDog;

  factory Animal.fromJson(Map<String, dynamic> jsonMap) =>
      _$AnimalFromJson(jsonMap);

  @override
  String toString() => toJson().toString();
}

@JsonEnum(alwaysCreate: true)
enum AnimalCatAnimalType {
  @JsonValue('cat')
  cat,
  @JsonValue('kitten')
  kitten,
}

extension AnimalCatAnimalTypeExt on AnimalCatAnimalType {
  static AnimalCatAnimalType fromName(String name) {
    return $enumDecode(_$AnimalCatAnimalTypeEnumMap, name);
  }

  String get jsonValue =>
      _$AnimalCatAnimalTypeEnumMap[this] ??
      (() => throw StateError('Invalid enum.'))();
}

@freezed
sealed class AnimalCat with _$AnimalCat implements OpenApiContent {
  const AnimalCat._();

  const factory AnimalCat({
    @JsonKey(name: 'animalType', includeIfNull: false)
    required AnimalCatAnimalType animalType,
    @JsonKey(name: 'lives', includeIfNull: false) @Default(9) int lives,
  }) = _AnimalCat;

  factory AnimalCat.fromJson(Map<String, dynamic> jsonMap) =>
      _$AnimalCatFromJson(jsonMap);

  @override
  String toString() => toJson().toString();
}

@freezed
sealed class Dog with _$Dog implements OpenApiContent {
  const Dog._();

  const factory Dog({
    @JsonKey(name: 'animalType', includeIfNull: false)
    required String animalType,
    @JsonKey(name: 'name', includeIfNull: false) required String name,
  }) = _Dog;

  factory Dog.fromJson(Map<String, dynamic> jsonMap) => _$DogFromJson(jsonMap);

  @override
  String toString() => toJson().toString();
}

@JsonSerializable()
@ApiUuidJsonConverter()
class OpenAnimal implements OpenApiContent {
  OpenAnimal();

  factory OpenAnimal.fromJson(Map<String, dynamic> jsonMap) =>
      _$OpenAnimalFromJson(jsonMap)
        .._additionalProperties.addEntries(
          jsonMap.entries.where((e) => !const <String>{}.contains(e.key)),
        );

  final Map<String, Object?> _additionalProperties = <String, Object?>{};

  Map<String, dynamic> toJson() =>
      Map.from(_additionalProperties)..addAll(_$OpenAnimalToJson(this));

  @override
  String toString() => toJson().toString();

  Map<String, Object?> get additionalProperties => _additionalProperties;

  void operator []=(String key, Object? value) =>
      _additionalProperties[key] = value;

  Object? operator [](String key) => _additionalProperties[key];
}

class UpdatePetResponse204 extends UpdatePetResponse {
  /// Pet updated
  UpdatePetResponse204.response204() : status = 204;

  @override
  final int status;

  @override
  final OpenApiContentType? contentType = null;

  @override
  Map<String, Object?> propertiesToString() => {
    'status': status,
    'contentType': contentType,
  };
}

@Freezed(unionKey: 'code')
sealed class UpdatePetResponseBody409
    with _$UpdatePetResponseBody409
    implements OpenApiContent {
  const UpdatePetResponseBody409._();

  /// Another pet has the name already.
  @FreezedUnionValue('name-in-use')
  const factory UpdatePetResponseBody409.nameInUse({
    @JsonKey(name: 'message', required: true) required String? message,
    @JsonKey(name: 'arguments', includeIfNull: false) required Pet arguments,
  }) = UpdatePetResponseBody409NameInUse;

  /// The pet is reserved.
  @FreezedUnionValue('pet-reserved')
  const factory UpdatePetResponseBody409.petReserved({
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'arguments', includeIfNull: false)
    required PetReservation arguments,
  }) = UpdatePetResponseBody409PetReserved;

  factory UpdatePetResponseBody409.fromJson(Map<String, dynamic> jsonMap) =>
      _$UpdatePetResponseBody409FromJson(jsonMap);

  @override
  String toString() => toJson().toString();
}

class UpdatePetResponse409 extends UpdatePetResponse
    implements OpenApiResponseBodyJson {
  /// The name is in use by another pet, or the pet is reserved.
  UpdatePetResponse409.response409(this.body)
    : status = 409,
      bodyJson = body.toJson();

  @override
  final int status;

  final UpdatePetResponseBody409 body;

  @override
  final Map<String, dynamic> bodyJson;

  @override
  final OpenApiContentType contentType = OpenApiContentType.parse(
    'application/json',
  );

  @override
  Map<String, Object?> propertiesToString() => {
    'status': status,
    'body': body,
    'bodyJson': bodyJson,
    'contentType': contentType,
  };
}

sealed class UpdatePetResponse extends OpenApiResponse
    implements HasSuccessResponse<void> {
  UpdatePetResponse();

  /// Pet updated
  factory UpdatePetResponse.response204() => UpdatePetResponse204.response204();

  /// The name is in use by another pet, or the pet is reserved.
  factory UpdatePetResponse.response409(UpdatePetResponseBody409 body) =>
      UpdatePetResponse409.response409(body);

  R map<R>({
    required ResponseMap<UpdatePetResponse204, R> on204,
    required ResponseMap<UpdatePetResponse409, R> on409,
    ResponseMap<UpdatePetResponse, R>? onElse,
  }) {
    if (this is UpdatePetResponse204) {
      return on204((this as UpdatePetResponse204));
    } else if (this is UpdatePetResponse409) {
      return on409((this as UpdatePetResponse409));
    } else if (onElse != null) {
      return onElse(this);
    } else {
      throw StateError('Invalid instance of type $this');
    }
  }

  /// status 204:  Pet updated
  @override
  void requireSuccess() {
    if (this is UpdatePetResponse204) {
      return;
    } else {
      throw OpenApiRequireSuccessException(this);
    }
  }
}

class GetAnimalResponse200 extends GetAnimalResponse
    implements OpenApiResponseBodyJson {
  /// An animal
  GetAnimalResponse200.response200(this.body)
    : status = 200,
      bodyJson = body.toJson();

  @override
  final int status;

  final Animal body;

  @override
  final Map<String, dynamic> bodyJson;

  @override
  final OpenApiContentType contentType = OpenApiContentType.parse(
    'application/json',
  );

  @override
  Map<String, Object?> propertiesToString() => {
    'status': status,
    'body': body,
    'bodyJson': bodyJson,
    'contentType': contentType,
  };
}

sealed class GetAnimalResponse extends OpenApiResponse
    implements HasSuccessResponse<Animal> {
  GetAnimalResponse();

  /// An animal
  factory GetAnimalResponse.response200(Animal body) =>
      GetAnimalResponse200.response200(body);

  R map<R>({
    required ResponseMap<GetAnimalResponse200, R> on200,
    ResponseMap<GetAnimalResponse, R>? onElse,
  }) {
    if (this is GetAnimalResponse200) {
      return on200((this as GetAnimalResponse200));
    } else if (onElse != null) {
      return onElse(this);
    } else {
      throw StateError('Invalid instance of type $this');
    }
  }

  /// status 200:  An animal
  @override
  Animal requireSuccess() {
    if (this is GetAnimalResponse200) {
      return (this as GetAnimalResponse200).body;
    } else {
      throw OpenApiRequireSuccessException(this);
    }
  }
}

abstract class Oneof implements ApiEndpoint {
  /// put: /pet/{petId}
  Future<UpdatePetResponse> updatePet({required String petId});

  /// get: /animal
  Future<GetAnimalResponse> getAnimal();
}

abstract class OneofClient implements OpenApiClient {
  factory OneofClient(Uri baseUri, OpenApiRequestSender requestSender) =>
      _OneofClientImpl._(baseUri, requestSender);

  OpenApiClientRequest createUpdatePetRequest({required String petId});

  /// put: /pet/{petId}
  ///
  Future<UpdatePetResponse> updatePet({required String petId});
  OpenApiClientRequest createGetAnimalRequest();

  /// get: /animal
  ///
  Future<GetAnimalResponse> getAnimal();
}

class _OneofClientImpl extends OpenApiClientBase implements OneofClient {
  _OneofClientImpl._(this.baseUri, this.requestSender);

  @override
  final Uri baseUri;

  @override
  final OpenApiRequestSender requestSender;

  @override
  OpenApiClientRequest createUpdatePetRequest({required String petId}) {
    final request = OpenApiClientRequest('put', '/pet/{petId}', []);
    request.addPathParameter('petId', encodeString(petId));
    return request;
  }

  /// put: /pet/{petId}
  ///
  @override
  Future<UpdatePetResponse> updatePet({required String petId}) async {
    final request = createUpdatePetRequest(petId: petId);
    return await sendRequest(request, {
      '204': (OpenApiClientResponse response) async =>
          UpdatePetResponse204.response204(),
      '409': (OpenApiClientResponse response) async =>
          UpdatePetResponse409.response409(
            UpdatePetResponseBody409.fromJson(
              await response.responseBodyJson(),
            ),
          ),
    });
  }

  @override
  OpenApiClientRequest createGetAnimalRequest() {
    final request = OpenApiClientRequest('get', '/animal', []);
    return request;
  }

  /// get: /animal
  ///
  @override
  Future<GetAnimalResponse> getAnimal() async {
    final request = createGetAnimalRequest();
    return await sendRequest(request, {
      '200': (OpenApiClientResponse response) async =>
          GetAnimalResponse200.response200(
            Animal.fromJson(await response.responseBodyJson()),
          ),
    });
  }
}

class OneofUrlResolve with OpenApiUrlEncodeMixin {
  /// put: /pet/{petId}
  ///
  OpenApiClientRequest updatePet({required String petId}) {
    final request = OpenApiClientRequest('put', '/pet/{petId}', []);
    request.addPathParameter('petId', encodeString(petId));
    return request;
  }

  /// get: /animal
  ///
  OpenApiClientRequest getAnimal() {
    final request = OpenApiClientRequest('get', '/animal', []);
    return request;
  }
}

class OneofRouter extends OpenApiServerRouterBase {
  OneofRouter(this.impl);

  final ApiEndpointProvider<Oneof> impl;

  @override
  void configure() {
    addRoute('/pet/{petId}', 'put', (OpenApiRequest request) async {
      return await impl.invoke(
        request,
        (Oneof impl) async => impl.updatePet(
          petId: paramRequired(
            name: 'petId',
            value: request.pathParameter('petId'),
            decode: (value) => paramToString(value),
          ),
        ),
      );
    }, security: []);
    addRoute('/animal', 'get', (OpenApiRequest request) async {
      return await impl.invoke(request, (Oneof impl) async => impl.getAnimal());
    }, security: []);
  }
}

class SecuritySchemes {}
