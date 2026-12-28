import 'dart:async';
import 'dart:convert';

import 'package:build/build.dart';
import 'package:built_collection/built_collection.dart';
import 'package:code_builder/code_builder.dart';
import 'package:collection/collection.dart' show IterableExtension;
import 'package:dart_style/dart_style.dart';
import 'package:logging/logging.dart';
import 'package:open_api_forked/v3.dart';
import 'package:openapi_base/openapi_base.dart';
import 'package:openapi_code_builder/src/custom_allocator.dart';
import 'package:openapi_code_builder/src/discriminated_unions.dart';
import 'package:openapi_code_builder/src/nullable_unions.dart';
import 'package:quiver/check.dart';
import 'package:recase/recase.dart';
import 'package:yaml/yaml.dart';

final _logger = Logger('openapi_code_builder');

class OpenApiLibraryGenerator {
  OpenApiLibraryGenerator(
    this.api, {
    required this.baseName,
    required this.partFileName,
    this.freezedPartFileName = '',
    this.useNullSafetySyntax = false,
    this.apiMethodsWithRequest = false,
    this.generateProvider = false,
    this.providerNamePrefix = '',
    this.ignoreSecuritySchemes = false,
  });

  final APIDocument api;

  /// base name for this API. Should be in `PascalCase`
  final String baseName;
  final String freezedPartFileName;
  final String partFileName;
  final bool useNullSafetySyntax;
  final bool apiMethodsWithRequest;
  final bool generateProvider;
  final String providerNamePrefix;
  final bool ignoreSecuritySchemes;

  final jsonSerializable = refer(
    'JsonSerializable',
    'package:json_annotation/json_annotation.dart',
  );
  final jsonValue = refer(
    'JsonValue',
    'package:json_annotation/json_annotation.dart',
  );
  final jsonKey = refer(
    'JsonKey',
    'package:json_annotation/json_annotation.dart',
  );
  final jsonEnum = refer(
    'JsonEnum',
    'package:json_annotation/json_annotation.dart',
  );
  final $enumDecode = refer(
    '\$enumDecode',
    'package:json_annotation/json_annotation.dart',
  );
  final _openApiContent = refer(
    'OpenApiContent',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiRequest = refer(
    'OpenApiRequest',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiResponse = refer(
    'OpenApiResponse',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiResponseBodyJson = refer(
    'OpenApiResponseBodyJson',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiResponseBodyJsonValue = refer(
    'OpenApiResponseBodyJsonValue',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiResponseBodyString = refer(
    'OpenApiResponseBodyString',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiResponseBodyBinary = refer(
    'OpenApiResponseBodyBinary',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiEndpoint = refer(
    'ApiEndpoint',
    'package:openapi_base/openapi_base.dart',
  );
  final _endpointProvider = refer(
    'ApiEndpointProvider',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiUrlEncodeMixin = refer(
    'OpenApiUrlEncodeMixin',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiClient = refer(
    'OpenApiClient',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiClientBase = refer(
    'OpenApiClientBase',
    'package:openapi_base/openapi_base.dart',
  );
  final _hasSuccessResponse = refer(
    'HasSuccessResponse',
    'package:openapi_base/openapi_base.dart',
  );
  final _requireSuccessException = refer(
    'OpenApiRequireSuccessException',
    'package:openapi_base/openapi_base.dart',
  );

  //  final _openApiHttpHeaders =
  //      refer('OpenApiHttpHeaders', 'package:openapi_base/openapi_base.dart');
  final _openApiClientRequestBodyJson = refer(
    'OpenApiClientRequestBodyJson',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiClientRequestBodyText = refer(
    'OpenApiClientRequestBodyText',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiClientRequestBodyBinary = refer(
    'OpenApiClientRequestBodyBinary',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiClientRequest = refer(
    'OpenApiClientRequest',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiClientResponse = refer(
    'OpenApiClientResponse',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiRequestSender = refer(
    'OpenApiRequestSender',
    'package:openapi_base/openapi_base.dart',
  );
  final _responseMapType = refer(
    'ResponseMap',
    'package:openapi_base/openapi_base.dart',
  );
  final _securityRequirement = refer(
    'SecurityRequirement',
    'package:openapi_base/openapi_base.dart',
  );
  final _securityRequirementScheme = refer(
    'SecurityRequirementScheme',
    'package:openapi_base/openapi_base.dart',
  );
  final _securitySchemeHttp = refer(
    'SecuritySchemeHttp',
    'package:openapi_base/openapi_base.dart',
  );
  final _securitySchemeHttpScheme = refer(
    'SecuritySchemeHttpScheme',
    'package:openapi_base/openapi_base.dart',
  );
  final _securitySchemeApiKey = refer(
    'SecuritySchemeApiKey',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiContentType = refer(
    'OpenApiContentType',
    'package:openapi_base/openapi_base.dart',
  );
  final _openApiContentTypeNullable =
      (refer(
                'OpenApiContentType',
                'package:openapi_base/openapi_base.dart',
              ).type
              as TypeReference)
          .rebuild((b) => b.isNullable = true);
  final _apiUuid = refer('ApiUuid', 'package:openapi_base/openapi_base.dart');
  final _apiUuidJsonConverter = refer(
    'ApiUuidJsonConverter',
    'package:openapi_base/openapi_base.dart',
  );
  final _freezed = refer(
    'freezed',
    'package:freezed_annotation/freezed_annotation.dart',
  );
  final _default = refer(
    'Default',
    'package:freezed_annotation/freezed_annotation.dart',
  );
  final _freezedClass = refer(
    'Freezed',
    'package:freezed_annotation/freezed_annotation.dart',
  );
  final _freezedUnionValue = refer(
    'FreezedUnionValue',
    'package:freezed_annotation/freezed_annotation.dart',
  );
  final _provider = refer('Provider', 'package:riverpod/riverpod.dart');
  final _streamProvider = refer(
    'StreamProvider',
    'package:riverpod/riverpod.dart',
  );
  final _required = refer('required', 'package:meta/meta.dart');
  final _override = refer('override');
  final _void = refer('void');
  final _uint8List = refer('Uint8List', 'dart:typed_data');
  final _typeString = refer('String');
  final _typeInteger = refer('int');
  final _typeDateTime = refer('DateTime');
  final _literalNullCode = literalNull.code;

  static const mediaTypeJson = OpenApiContentType.json;

  final createdSchema = <APISchemaObject, Reference>{};
  final createdEnums = <String, Reference>{};
  final _unionNames = <String>{};
  late final _reservedSchemaNames =
      api.components?.schemas.keys.map(_classNameForComponent).toSet() ??
      <String>{};
  final securitySchemes = <String, Expression>{};

  final lb = LibraryBuilder();
  final securitySchemesClass = ClassBuilder()..name = 'SecuritySchemes';
  final List<Expression?> routerConfig = <Expression>[];

  var myRequireFreezed = false;
  void requireFreezed() {
    if (myRequireFreezed) {
      return;
    }
    if (freezedPartFileName.isEmpty) {
      throw StateError(
        'freeze is required, but no freezedPartFileName was given.',
      );
    }
    lb.body.insert(1, Directive.part(freezedPartFileName));
    myRequireFreezed = true;
  }

  Library generate() {
    lb.body.add(Directive.part(partFileName));
    simplifyNullableUnions(api);

    // create class for each schema..
    final components = api.components;
    for (final MapEntry(:key, :value)
        in components?.schemas.entries ??
            <MapEntry<String, APISchemaObject>>[]) {
      _schemaReference(key, value);
    }
    final securitySchemes = components?.securitySchemes;
    if (securitySchemes != null && !ignoreSecuritySchemes) {
      for (final securityScheme in securitySchemes.entries) {
        _securitySchemeReference(securityScheme.key, securityScheme.value);
      }
    }

    // Create path configs
    final clientInterface = ClassBuilder()
      ..name = '${baseName}Client'
      ..implements.add(_openApiClient)
      ..abstract = true;
    final fields = [
      MapEntry('baseUri', refer('Uri')),
      MapEntry('requestSender', _openApiRequestSender),
    ];
    final providerClosure = Method(
      (mb) => mb
        ..lambda = true
        ..requiredParameters.add(Parameter((pb) => pb..name = 'ref'))
        ..body = refer('StateError')([
          literalString('must be overwritten'),
        ]).thrown.code,
    ).closure;
    final clientProviderName = '${baseName}ClientProvider'.camelCase;
    if (generateProvider) {
      lb.body.add(
        declareFinal(clientProviderName)
            .assign(
              _provider.addGenerics(refer(clientInterface.name!.pascalCase))([
                providerClosure,
              ]),
            )
            .statement,
      );
    }

    final urlResolveClass = ClassBuilder()
      ..name = '${baseName}UrlResolve'
      ..mixins.add(_openApiUrlEncodeMixin);
    final clientClass = ClassBuilder()
      ..name = '_${baseName}ClientImpl'
      ..extend = _openApiClientBase
      ..implements.add(refer(clientInterface.name!))
      ..constructors.add(
        Constructor(
          (cb) => cb
            ..name = '_'
            ..requiredParameters.addAll(
              fields.map(
                (f) => Parameter(
                  (pb) => pb
                    ..name = f.key
                    ..toThis = true,
                ),
              ),
            ),
        ),
      )
      ..fields.addAll(
        fields.map(
          (f) => Field(
            (fb) => fb
              ..name = f.key
              ..type = f.value
              ..annotations.add(_override)
              ..modifier = FieldModifier.final$,
          ),
        ),
      );
    clientInterface.constructors.add(
      Constructor(
        (cb) => cb
          ..factory = true
          ..requiredParameters.addAll(
            fields.map(
              (f) => Parameter(
                (pb) => pb
                  ..name = f.key
                  ..type = f.value,
              ),
            ),
          )
          ..body = refer(
            clientClass.name!,
          ).newInstanceNamed('_', fields.map((f) => refer(f.key))).code,
      ),
    );
    final c = Class((cb) {
      cb.name = baseName;
      cb.implements.add(_openApiEndpoint);
      //      cb.types.add(TypeReference((b) => b
      //        ..symbol = 'T'
      //        ..bound = _openApiRequest));
      cb.abstract = true;
      for (final (path: pathKey, :pathItem, :method, :operation)
          in api.operations) {
        final pathName = pathKey
            .replaceAll(
              // language=RegExp
              RegExp(r'[{}]'),
              '',
            )
            .camelCase;
        final operationName = operation.id == null
            ? '$pathName'
                  '${method.pascalCase}'
            : operation.id!.camelCase;

        final responseClass = ClassBuilder();
        responseClass
          ..name = '${operationName.pascalCase}Response'
          ..sealed = true
          ..extend = _openApiResponse
          ..constructors.add(Constructor());
        //            ..constructors.add(Constructor((cb) => cb
        //              ..name = '_'
        //              ..requiredParameters.add(Parameter((pb) => pb
        //                ..name = 'status'
        //                ..toThis = true))))
        final mapMethod = MethodBuilder()
          ..name = 'map'
          ..types.add(const Reference('R'))
          ..returns = const Reference('R');
        final mapCode = <Code>[];
        Reference? successResponseBodyType;
        Reference? successResponseCodeType;
        MapEntry<String, APIResponse?>? successApiResponse;
        final clientResponseParse = <String, Expression>{};
        for (final response in operation.responses.entries) {
          final statusAsParameter = response.key == 'default';
          final codeName = response.key.pascalCase;
          final responseCodeClass = ClassBuilder()
            ..extend = refer(responseClass.name!)
            ..name = '${responseClass.name}$codeName'
            ..fields.add(
              Field(
                (fb) => fb
                  ..name = 'status'
                  ..annotations.add(_override)
                  ..modifier = FieldModifier.final$
                  ..type = refer('int'),
              ),
            );
          mapMethod.optionalParameters.add(
            Parameter(
              (pb) => pb
                ..name = 'on$codeName'
                ..asRequired(this, true)
                ..named = true
                ..type = _responseMapType
                    .addGenerics(refer(responseCodeClass.name!))
                    .addGenerics(const Reference('R')),
            ),
          );
          if (mapCode.isNotEmpty) {
            mapCode.add(const Code(' else '));
          }
          mapCode.add(const Code('if (this is '));
          mapCode.add(refer(responseCodeClass.name!).code);
          mapCode.add(const Code(') {'));
          mapCode.add(
            refer('on$codeName')([
              refer('this').asA(refer(responseCodeClass.name!)),
            ]).returned.statement,
          );
          mapCode.add(const Code('}'));
          final clientResponseParseParams = <Expression>[];
          final constructor = Constructor((cb) {
            cb
              ..name = 'response$codeName'
              ..docs.addDartDoc(response.value.description);

            refer(cb.name!);
            if (statusAsParameter) {
              cb
                ..requiredParameters.add(
                  Parameter(
                    (pb) => pb
                      ..name = 'status'
                      ..type = refer('int'),
                  ),
                )
                ..initializers.add(
                  refer('status').assign(refer('status')).code,
                );
              clientResponseParseParams.add(
                refer('response').property('status'),
              );
            } else {
              cb.initializers.add(
                refer(
                  'status',
                ).assign(literalNum(int.parse(response.key))).code,
              );
            }
            final content = response.value.content[mediaTypeJson.contentType];
            //              OpenApiContentType responseContentType;
            Code? responseContentTypeAssignment = _literalNullCode;
            Reference? bodyType;
            if (content != null) {
              const responseContentType = OpenApiContentType.json;
              responseContentTypeAssignment = _openApiContentType
                  .newInstanceNamed('parse', [
                    literalString(responseContentType.toString()),
                  ])
                  .code;
              final responseSchema = content.schema!;
              final bodyIsObject =
                  responseSchema.types.length <= 1 &&
                  (responseSchema.type ?? APIType.object) == APIType.object;
              final parentName = _responseBodyTypeName(
                responseClass.name!,
                codeName,
                responseSchema,
              );
              final type = bodyIsObject
                  ? _schemaReference(parentName, responseSchema)
                  : _jsonValueType(parentName, responseSchema);
              bodyType = type;
              cb.requiredParameters.add(
                Parameter(
                  (pb) => pb
                    ..name = 'body'
                    ..type = type
                    ..toThis = true,
                ),
              );
              responseCodeClass.fields.add(
                Field(
                  (fb) => fb
                    ..name = 'body'
                    ..type = type
                    ..modifier = FieldModifier.final$,
                ),
              );
              if (bodyIsObject) {
                cb.initializers.add(
                  refer(
                    'bodyJson',
                  ).assign(refer('body').property('toJson')([])).code,
                );

                clientResponseParseParams.add(
                  type.newInstanceNamed('fromJson', [
                    refer(
                      'response',
                    ).property('responseBodyJson')([]).awaited,
                  ]),
                );
                responseCodeClass.fields.add(
                  Field(
                    (fb) => fb
                      ..name = 'bodyJson'
                      ..annotations.add(_override)
                      ..type = _referType(
                        'Map',
                        generics: [_typeString, refer('dynamic')],
                      )
                      ..modifier = FieldModifier.final$,
                  ),
                );
                responseCodeClass.implements.add(_openApiResponseBodyJson);
              } else {
                cb.initializers.add(
                  refer(
                    'bodyJsonValue',
                  ).assign(_encodeJson(responseSchema, refer('body'))).code,
                );
                clientResponseParseParams.add(
                  _parseJson(
                    parentName: parentName,
                    schema: responseSchema,
                    expression: refer(
                      'response',
                    ).property('responseBodyJsonDynamic')([]).awaited,
                  ),
                );
                responseCodeClass.fields.add(
                  Field(
                    (fb) => fb
                      ..name = 'bodyJsonValue'
                      ..annotations.add(_override)
                      ..type = _referType('Object', isNullable: true)
                      ..modifier = FieldModifier.final$,
                  ),
                );
                responseCodeClass.implements.add(
                  _openApiResponseBodyJsonValue,
                );
              }
            } else {
              if (response.value.content.length == 1) {
                final responseContent = response.value.content.entries.first;
                final responseContentType = OpenApiContentType.parse(
                  responseContent.key,
                );
                responseContentTypeAssignment = _openApiContentType
                    .newInstanceNamed('parse', [
                      literalString(responseContentType.toString()),
                    ])
                    .code;
                bodyType = _toDartType(
                  '${responseCodeClass}Content',
                  responseContent.value.schema!,
                );
                checkState(
                  responseContent.value.schema!.type == APIType.string,
                  message:
                      'schema type not supported for content type '
                      '${responseContent.key}: '
                      '${responseContent.value.schema!.type}',
                );
                responseCodeClass.fields.add(
                  Field(
                    (fb) => fb
                      ..name = 'body'
                      ..type = bodyType
                      ..annotations.add(_override)
                      ..modifier = FieldModifier.final$,
                  ),
                );
                if (responseContent.key.contains('*')) {
                  responseContentTypeAssignment = null;
                  cb.requiredParameters.add(
                    Parameter(
                      (pb) => pb
                        ..type = _openApiContentType
                        ..name = 'contentType'
                        ..toThis = true,
                    ),
                  );
                  clientResponseParseParams.add(
                    refer(
                      'response',
                    ).property('responseContentType')([]).nullChecked,
                  );
                }
                cb.requiredParameters.add(
                  Parameter(
                    (pb) => pb
                      ..name = 'body'
                      ..type = bodyType
                      ..toThis = true,
                  ),
                );
                if (_typeString == bodyType) {
                  responseCodeClass.implements.add(
                    _openApiResponseBodyString,
                  );
                  clientResponseParseParams.add(
                    refer(
                      'response',
                    ).property('responseBodyString')([]).awaited,
                  );
                } else if (_uint8List == bodyType) {
                  responseCodeClass.implements.add(
                    _openApiResponseBodyBinary,
                  );
                  clientResponseParseParams.add(
                    refer(
                      'response',
                    ).property('responseBodyBytes')([]).awaited,
                  );
                } else {
                  throw StateError(
                    'Unsupported bodyType $bodyType for responses.',
                  );
                }
              }
            }
            if (response.key.startsWith('2') ||
                (response.key == 'default' &&
                    successResponseBodyType == null)) {
              successResponseCodeType = refer(responseCodeClass.name!);
              successResponseBodyType = bodyType;
              successApiResponse = response;
            }
            responseCodeClass.fields.add(
              Field(
                (fb) => fb
                  ..name = 'contentType'
                  ..type = responseContentTypeAssignment == _literalNullCode
                      ? _openApiContentTypeNullable
                      : _openApiContentType
                  ..annotations.add(_override)
                  ..modifier = FieldModifier.final$
                  ..assignment = responseContentTypeAssignment,
              ),
            );
          });

          responseCodeClass.constructors.add(
            (constructor.toBuilder()
                  ..requiredParameters.map(
                    (pb) => (pb.toBuilder()..type = pb.toThis ? null : pb.type)
                        .build(),
                  ))
                .build(),
          );
          responseCodeClass.methods.add(
            Method(
              (mb) => mb
                ..name = 'propertiesToString'
                ..annotations.add(_override)
                ..returns = _referType(
                  'Map',
                  generics: [_typeString, refer('Object').asNullable(true)],
                )
                ..lambda = true
                ..body = literalMap(
                  Map.fromEntries(
                    responseCodeClass.fields.build().map(
                      (f) => MapEntry(literalString(f.name), refer(f.name)),
                    ),
                  ),
                ).code,
            ),
          );
          responseClass.constructors.add(
            (constructor.toBuilder()
                  ..factory = true
                  ..initializers.clear()
                  ..requiredParameters.map(
                    (pb) => (pb.toBuilder()..toThis = false).build(),
                  )
                  ..body = refer(responseCodeClass.name!)
                      .newInstanceNamed(
                        constructor.name!,
                        constructor.requiredParameters
                            .map((e) => refer(e.name))
                            .toList(),
                      )
                      .code)
                .build(),
          );
          clientResponseParse[response.key] = Method(
            (mb) => mb
              ..modifier = MethodModifier.async
              ..requiredParameters.add(
                Parameter(
                  (pb) => pb
                    ..name = 'response'
                    ..type = _openApiClientResponse,
                ),
              )
              ..body = refer(responseCodeClass.name!)
                  .newInstanceNamed(
                    constructor.name!,
                    clientResponseParseParams,
                  )
                  .code,
          ).closure;
          lb.body.add(responseCodeClass.build());
        }
        if (mapCode.isNotEmpty) {
          mapMethod.optionalParameters.add(
            Parameter(
              (pb) => pb
                ..name = 'onElse'
                // ..asRequired(this, true)
                ..named = true
                ..type = _responseMapType
                    .addGenerics(refer(responseClass.name!))
                    .addGenerics(const Reference('R'))
                    .asNullable(true),
            ),
          );
          mapCode.add(const Code('else '));
          mapCode.add(
            ifStatement(
              refer('onElse').notEqualTo(literalNull),
              refer('onElse')([refer('this')]).returned.statement,
              elseCode: refer('StateError')
                  .newInstance([
                    literalString(r'Invalid instance of type $this'),
                  ])
                  .thrown
                  .statement,
            ),
          );
          // mapCode.add(const Code(r'''
          //     if (onElse != null) {
          //       return onElse();
          //     } else {
          //       throw StateError('Invalid instance type $this');
          //     }'''));
          // mapCode.add(const Code('}'));
        }
        mapMethod.body = Block.of(mapCode);
        responseClass.methods.add(mapMethod.build());

        if (successApiResponse != null) {
          ArgumentError.checkNotNull(
            successResponseCodeType,
            'successResponseCodeType',
          );
          responseClass.implements.add(
            _hasSuccessResponse.addGenerics(successResponseBodyType ?? _void),
          );
          responseClass.methods.add(
            Method(
              (mb) => mb
                ..name = 'requireSuccess'
                ..addDartDoc(
                  successApiResponse!.value!.description,
                  prefix: 'status ${successApiResponse!.key}: ',
                )
                ..annotations.add(_override)
                ..returns = successResponseBodyType ?? _void
                ..body = Block.of([
                  const Code('if (this is '),
                  successResponseCodeType!.code,
                  const Code(') {'),
                  successResponseBodyType == null
                      // success, but no body.
                      ? const Code('return;')
                      : refer('this')
                            .asA(successResponseCodeType!)
                            .property('body')
                            .returned
                            .statement,
                  const Code('} else {'),
                  _requireSuccessException
                      .newInstance([refer('this')])
                      .thrown
                      .statement,
                  const Code('}'),
                ]),
            ),
          );
        }

        lb.body.add(responseClass.build());

        final clientDataClass = ClassBuilder()
          ..name = operationName.pascalCase
          ..sealed = true
          ..mixins.add(refer('_\$${operationName.pascalCase}'))
          ..annotations.add(_freezed);
        final clientDataConstructor = ConstructorBuilder()
          ..factory = true
          ..redirect = refer('_${operationName.pascalCase}');

        final clientMethod = MethodBuilder()
          ..name = operationName
          ..addDartDoc(operation.summary)
          ..addDartDoc(operation.description)
          ..docs.add('/// $method: $pathKey')
          ..docs.add('///')
          ..returns = _referType(
            'Future',
            generics: [refer(responseClass.name!)],
          )
          ..modifier = MethodModifier.async;
        final createClientRequestCode = <Code>[
          declareFinal('request')
              .assign(
                _openApiClientRequest.newInstance([
                  literalString(method),
                  literalString(pathKey),
                  _operationSecurityRequirements(
                    operation.security ?? api.security,
                  ),
                ]),
              )
              .statement,
        ];
        final clientCodeRequest = refer('request');

        cb.methods.add(
          Method((mb) {
            mb
              ..name = operationName
              ..addDartDoc(operation.summary)
              ..addDartDoc(operation.description)
              ..docs.add('/// $method: $pathKey')
              ..returns = _referType(
                'Future',
                generics: [refer(responseClass.name!)],
              );

            final routerParams = <Expression>[];
            final routerParamsNamed = <String, Expression>{};

            if (apiMethodsWithRequest) {
              mb.requiredParameters.add(
                Parameter(
                  (pb) => pb
                    ..name = 'request'
                    ..type = _openApiRequest,
                ),
              );
              routerParams.add(refer('request'));
            }

            // ignore: avoid_function_literals_in_foreach_calls
            final allParameters = [
              ...pathItem.parameters,
              ...operation.parameters,
            ];
            for (final param in allParameters) {
              final paramType = _toDartType(operationName, param.schema!);
              final paramNameCamelCase = param.name!.camelCase;
              clientMethod.addDartDoc(
                param.description,
                prefix: '* [$paramNameCamelCase]:',
              );
              final p = Parameter(
                (pb) => pb
                  ..name = paramNameCamelCase
                  ..type = paramType.asNullable(!param.isRequired)
                  ..asRequired(this, param.isRequired)
                  ..named = true,
              );
              mb.optionalParameters.add(p);
              clientMethod.optionalParameters.add(p);
              clientDataConstructor.optionalParameters.add(
                p.rebuild(
                  (pb) => pb,
                  // ..toThis = true
                ),
              );
              // clientDataClass.fields.add(Field((fb) => fb
              //   ..name = paramNameCamelCase
              //   ..modifier = FieldModifier.final$
              //   ..type = paramType.asNullable(!param.isRequired)));

              Expression decodeParameter(Expression? expression) {
                return refer(
                  param.isRequired ? 'paramRequired' : 'paramOpt',
                )([], {
                  'name': literalString(param.name!),
                  'value': expression!,
                  'decode': Method(
                    (mb) => mb
                      ..lambda = true
                      ..requiredParameters.add(
                        Parameter((pb) => pb..name = 'value'),
                      )
                      ..body = _decodeParameterFrom(
                        parentName: operationName,
                        schema: param.schema,
                        type: paramType,
                        expression: refer('value'),
                      ).code,
                  ).closure,
                });
              }

              final paramLocation = ArgumentError.checkNotNull(
                param.location,
              );
              final paramName = ArgumentError.checkNotNull(param.name);
              routerParamsNamed[paramNameCamelCase] = decodeParameter(
                _readFromRequest(paramLocation, paramName),
              );
              createClientRequestCode.add(
                _writeToRequest(
                  clientCodeRequest,
                  paramLocation,
                  paramName,
                  _encodeParameter(
                    schema: param.schema,
                    type: paramType,
                    expression: refer(paramNameCamelCase),
                    isRequired: param.isRequired,
                    explode: param.effectiveExplode,
                  ),
                ).statement,
              );
            }
            final urlResolverMethod = clientMethod.build().toBuilder()
              ..returns = _openApiClientRequest
              ..modifier = null
              ..body = Block.of(
                createClientRequestCode +
                    [clientCodeRequest.returned.statement],
              );
            urlResolveClass.methods.add(urlResolverMethod.build());

            final body = operation.requestBody;
            if (body != null && body.content.isNotEmpty) {
              final entry = body.content.entries.first;

              if (body.content.length > 1) {
                _logger.warning(
                  'Right now we only support one request body, '
                  'but found: ${body.content.keys}, only using $entry',
                );
              }

              Map.fromEntries([entry]).forEach((key, reqBody) {
                final contentType = OpenApiContentType.parse(key);
                //                final ct = OpenApiContentType.allKnown
                //                    .firstWhere((element) => element.matches(contentType));
                _createRequestBody(
                  contentType,
                  reqBody,
                  operationName,
                  mb,
                  routerParams,
                  clientMethod,
                  createClientRequestCode,
                );
              });
            }

            _routerConfig(
              pathKey,
              method,
              refer('impl').property('invoke')([
                refer('request'),
                Method(
                  (m) => m
                    ..requiredParameters.add(
                      Parameter(
                        (pb) => pb
                          ..type = refer(baseName)
                          ..name = 'impl',
                      ),
                    )
                    ..lambda = true
                    ..body = refer('impl')
                        .property(operationName)(
                          routerParams,
                          routerParamsNamed,
                        )
                        //                        .returned
                        .code
                    ..modifier = MethodModifier.async,
                ).closure,
              ]),
              operation.security ?? api.security,
            ); //.property(operationName)(parameters));
          }),
        );

        final clientMethodCreateRequest = MethodBuilder()
          ..name = 'create${operationName.pascalCase}Request'
          ..requiredParameters = clientMethod.requiredParameters
          ..optionalParameters = clientMethod.optionalParameters
          ..returns = _openApiClientRequest
          ..body = Block.of([
            ...createClientRequestCode,
            refer('request').returned.statement,
          ]);
        final x = clientMethodCreateRequest.build();

        clientMethod.body = Block.of([
          declareFinal(
                'request',
              )
              .assign(
                refer(clientMethodCreateRequest.name ?? '')(
                  [
                    ...x.requiredParameters,
                    ...x.optionalParameters,
                  ].where((p) => !p.named).map((p) => refer(p.name)).toList(),
                  Map.fromEntries(
                    [...x.requiredParameters, ...x.optionalParameters]
                        .where((p) => p.named)
                        .map((p) => MapEntry(p.name, refer(p.name))),
                  ),
                ),
              )
              .statement,
          refer('sendRequest')([
            refer('request'),
            literalMap(clientResponseParse),
          ]).awaited.returned.statement,
        ]);
        clientClass.methods.add(
          (clientMethodCreateRequest..annotations.add(_override)).build(),
        );
        clientClass.methods.add(
          (clientMethod..annotations.add(_override)).build(),
        );
        clientInterface.methods.add(
          (clientMethodCreateRequest.build().toBuilder()
                ..annotations.clear()
                ..body = null)
              .build(),
        );
        clientInterface.methods.add(
          (clientMethod.build().toBuilder()
                ..annotations.clear()
                ..body = null)
              .build(),
        );
        if (generateProvider && method.toLowerCase() == 'get') {
          final params = clientDataConstructor.build().optionalParameters;
          clientDataClass.constructors.add(clientDataConstructor.build());
          // clientDataClass.build().fields.
          if (params.length > 1) {
            lb.body.add(clientDataClass.build());
            requireFreezed();
          }

          // final baseBaseIdGet = _i1.StreamProvider.family<BaseBaseIdGetResponse, BaseBaseIdGet>((ref, arg) {
          //   final client = ref.watch(mywarmApiClientProvider);
          //   return Stream.fromFuture(client.baseBaseIdGet(baseId: arg.baseId));
          // });
          final m = Method((mb) {
            mb.requiredParameters.add(Parameter((pb) => pb..name = 'ref'));
            if (params.isNotEmpty) {
              mb.requiredParameters.add(Parameter((pb) => pb..name = 'arg'));
            }
            mb.body = Block.of([
              declareFinal('client')
                  .assign(
                    refer('ref').property('watch')([
                      refer(clientProviderName),
                    ]),
                  )
                  .statement,
              refer('Stream')
                  .property('fromFuture')([
                    refer('client').property(operationName)(
                      [],
                      params.isEmpty
                          ? {}
                          : params.length == 1
                          ? {params.first.name: refer('arg')}
                          : Map.fromEntries(
                              params.map(
                                (f) => MapEntry(
                                  f.name,
                                  refer('arg').property(f.name),
                                ),
                              ),
                            ),
                    ),
                  ])
                  .returned
                  .statement,
            ]);
          });
          final providerName =
              '${providerNamePrefix.isEmpty ? operationName.camelCase : '$providerNamePrefix${operationName.pascalCase}'}Provider';
          final Expression createProvider;
          if (params.isEmpty) {
            createProvider = _streamProvider.property('autoDispose')(
              [m.closure],
              {},
              [refer(responseClass.name!)],
            );
          } else {
            createProvider = _streamProvider
                .property('autoDispose')
                .property('family')
                .call(
                  [m.closure],
                  {},
                  [
                    refer(responseClass.name!),
                    params.length > 1
                        ? refer(clientDataClass.name!)
                        : params.first.type!,
                  ],
                );
          }
          lb.body.add(
            Field(
              (fb) => fb
                ..name = providerName
                ..modifier = FieldModifier.final$
                ..addDartDoc(operation.summary)
                ..addDartDoc(operation.description)
                ..assignment = createProvider.code,
            ),
          );
        }
      }
    });
    lb.body.add(c);
    lb.body.add(clientInterface.build());
    lb.body.add(clientClass.build());
    lb.body.add(urlResolveClass.build());

    lb.body.add(
      Class((cb) {
        cb.name = '${baseName}Router';
        cb.constructors.add(
          Constructor(
            (cb) => cb
              ..requiredParameters.add(
                Parameter(
                  (pb) => pb
                    ..name = 'impl'
                    ..toThis = true,
                ),
              ),
          ),
        );
        cb.extend = refer(
          'OpenApiServerRouterBase',
          'package:openapi_base/openapi_base.dart',
        );
        cb.fields.add(
          Field(
            (fb) => fb
              ..name = 'impl'
              ..type = _endpointProvider.addGenerics(refer(c.name))
              ..modifier = FieldModifier.final$,
          ),
        );
        cb.methods.add(
          Method(
            (mb) => mb
              ..name = 'configure'
              ..annotations.add(_override)
              ..returns = refer('void')
              ..body = Block.of(routerConfig.map((e) => e!.statement)),
          ),
        );
      }),
    );
    lb.body.add(securitySchemesClass.build());

    _resolveUnionRedirects();
    return lb.build();
  }

  /// A redirect names a class Freezed will generate. Reserve the complete
  /// library first, including components declared later and operation types.
  void _resolveUnionRedirects() {
    if (_unionNames.isEmpty) {
      return;
    }
    final taken = <String>{};
    final unions = <String, int>{};
    for (final (index, declaration) in lb.body.build().indexed) {
      switch (declaration) {
        case Class(:final name):
          taken.add(name);
          if (_unionNames.contains(name)) {
            unions[name] = index;
          }
        case Enum(:final name):
          taken.add(name);
        case Extension(name: final name?):
          taken.add(name);
      }
    }
    // Resolve conflicts between unions independently of declaration order.
    final names = unions.keys.toList()..sort();
    for (final name in names) {
      final index = unions[name]!;
      final union = lb.body[index] as Class;
      lb.body[index] = union.rebuild((cb) {
        cb.constructors.map((constructor) {
          final base = constructor.redirect?.symbol;
          if (base == null) {
            return constructor;
          }
          final target = _availableName(base, taken);
          taken.add(target);
          return target == base
              ? constructor
              : constructor.rebuild((c) => c.redirect = refer(target));
        });
      });
    }
  }

  Expression _readFromRequest(APIParameterLocation location, String name) {
    switch (location) {
      case APIParameterLocation.query:
        return refer('request').property('queryParameter')([
          literalString(name),
        ]);
      case APIParameterLocation.header:
        return refer('request').property('headerParameter')([
          literalString(name),
        ]);
      case APIParameterLocation.path:
        return refer('request').property('pathParameter')([
          literalString(name),
        ]);
      case APIParameterLocation.cookie:
        return refer('request').property('cookieParameter')([
          literalString(name),
        ]);
    }
    // throw StateError('Invalid location: $location');
  }

  Expression _writeToRequest(
    Reference request,
    APIParameterLocation location,
    String name,
    Expression value,
  ) {
    switch (location) {
      case APIParameterLocation.query:
        return request.property('addQueryParameter')([
          literalString(name),
          value,
        ]);
      case APIParameterLocation.header:
        return request.property('addHeaderParameter')([
          literalString(name),
          value,
        ]);
      case APIParameterLocation.path:
        return request.property('addPathParameter')([
          literalString(name),
          value,
        ]);
      case APIParameterLocation.cookie:
        return request.property('addCookieParameter')([
          literalString(name),
          value,
        ]);
    }
    // throw StateError('Invalid location: $location');
  }

  void _createRequestBody(
    OpenApiContentType contentType,
    APIMediaType reqBody,
    String operationName,
    MethodBuilder mb,
    List<Expression?> routerParams,
    MethodBuilder clientMethod,
    List<Code> createClientRequestCode,
  ) {
    _logger.finer('reqBody.schema: ${reqBody.schema}');

    void addRequestBody(
      Reference bodyType,
      Expression encodeBody,
      Expression? decodeBody,
    ) {
      mb.addDartDoc(reqBody.schema!.description, prefix: '[body]:');
      mb.requiredParameters.add(
        Parameter(
          (pb) => pb
            ..name = 'body'
            ..type = bodyType,
        ),
      );
      clientMethod.addDartDoc(reqBody.schema!.description, prefix: '[body]:');
      clientMethod.requiredParameters.add(
        Parameter(
          (pb) => pb
            ..name = 'body'
            ..type = bodyType,
        ),
      );

      createClientRequestCode.add(
        refer('request').property('setBody')([encodeBody]).statement,
      );
      routerParams.add(decodeBody);
    }

    createClientRequestCode.add(
      refer('request')
          .property('setHeader')([
            literalString(OpenApiHttpHeaders.contentType),
            literalString(contentType.toString()),
          ])
          .statement,
    );

    if (contentType.matches(OpenApiContentType.textPlain)) {
      addRequestBody(
        _typeString,
        _openApiClientRequestBodyText.newInstance([refer('body')]),
        refer('request').property('readBodyString')([]).awaited,
      );
    } else if (contentType.matches(OpenApiContentType.octetStream)) {
      addRequestBody(
        _toDartType(operationName, reqBody.schema!),
        _openApiClientRequestBodyBinary.newInstance([refer('body')]),
        refer('request').property('readBodyBytes')([]).awaited,
      );
    } else {
      // final reference = _schemaReference(
      //     '${operationName.pascalCase}Schema', reqBody.schema!);
      final schema = reqBody.schema!;
      final bodyIsObject =
          schema.types.length <= 1 &&
          (schema.type == null || schema.type == APIType.object);
      // Only json values are decoded by their schema, other content types
      // (e.g. `image/png` with `format: binary`) keep the plain cast.
      final bodyIsJsonValue =
          !bodyIsObject && contentType.matches(OpenApiContentType.json);
      final parentName = '${operationName.pascalCase}Schema';
      final reference = bodyIsJsonValue
          ? _jsonValueType(parentName, schema)
          : _toDartType(parentName, schema);

      final readJsonBodyMethodName = bodyIsObject
          ? 'readJsonBody'
          : 'readJsonBodyDynamic';
      final mapExpression = contentType.matches(OpenApiContentType.json)
          ? refer('request').property(readJsonBodyMethodName)([]).awaited
          : (contentType.matches(OpenApiContentType.urlencoded)
                ? refer(
                    'request',
                  ).property('readUrlEncodedBodyFlat')([]).awaited
                : literalConstMap({}, refer('String'), refer('dynamic')));
      final jsonReference = switch (bodyIsObject) {
        true => refer('body').property('toJson')([]),
        false => _encodeJson(schema, refer('body')),
      };
      final decodeExpression = bodyIsObject
          ? reference.property('fromJson')([mapExpression])
          : bodyIsJsonValue
          ? _parseJson(
              parentName: parentName,
              schema: schema,
              expression: mapExpression,
            )
          : mapExpression.asA(reference);

      addRequestBody(
        reference,
        _openApiClientRequestBodyJson.newInstance([jsonReference]),
        decodeExpression,
      );
    }
  }

  void _routerConfig(
    String path,
    String operation,
    Expression? handler,
    List<APISecurityRequirement?>? security,
  ) {
    _logger.fine('RouteConfig for $path - security: $security');
    routerConfig.add(
      refer('addRoute')(
        [
          literalString(path),
          literalString(operation),
          Method(
            (mb) => mb
              ..modifier = MethodModifier.async
              ..requiredParameters.add(
                Parameter(
                  (pb) => pb
                    ..name = 'request'
                    ..type = _openApiRequest,
                ),
              )
              ..body = Block.of([handler!.awaited.returned.statement]),
          ).closure,
        ],
        {'security': _operationSecurityRequirements(security)},
      ),
    );
  }

  LiteralListExpression _operationSecurityRequirements(
    List<APISecurityRequirement?>? security,
  ) {
    if (ignoreSecuritySchemes) {
      return literalList([]);
    }
    return literalList(
      security?.map(
            (security) => _securityRequirement([], {
              'schemes': literalList(
                security!.requirements.entries.map(
                  (req) => _securityRequirementScheme.newInstance([], {
                    'scheme': refer(
                      securitySchemesClass.name!,
                    ).property(req.key.camelCase),
                    'scopes': literalList(req.value),
                  }),
                ),
              ),
            }),
          ) ??
          [],
    );
  }

  String _classNameForComponent(String componentName) {
    return componentName.pascalCase;
  }

  static String _availableName(String base, Set<String> taken) {
    var candidate = base;
    for (var suffix = 2; taken.contains(candidate); suffix++) {
      candidate = '$base$suffix';
    }
    return candidate;
  }

  String? _componentNameFromReferenceUri(Uri? referenceUri) {
    if (referenceUri == null) {
      return null;
    }
    final segments = referenceUri.pathSegments;
    if (segments[0] == 'components' && segments[1] == 'schemas') {
      final name = _classNameForComponent(segments[2]);
      return name;
    }
    return null;
  }

  Reference _schemaReference(
    String key,
    APISchemaObject schemaObject, {
    bool isBaseClass = false,
  }) {
    _logger.finer('Looking up ${schemaObject.referenceURI}');
    final uri = schemaObject.referenceURI;
    final componentName =
        _componentNameFromReferenceUri(uri) ?? _classNameForComponent(key);

    // Check before the cache lookup too. A component can be declared before
    // another schema tries to implement it via allOf.
    if (isBaseClass &&
        DiscriminatedUnion.of(componentName, schemaObject) != null) {
      throw UnsupportedError(
        '$componentName: cannot use a Freezed union as an allOf base.',
      );
    }

    if (createdSchema[schemaObject] case final ref?) {
      _logger.finest('Found already created for this schema reference.');
      return ref;
    }

    final found = createdSchema.values.firstWhereOrNull(
      (element) => element.symbol == componentName,
    );
    if (found != null) {
      _logger.finest('We found it.');
      return found;
    }
    final reference = refer(componentName);
    createdSchema[schemaObject] = reference;
    _reservedSchemaNames.add(componentName);

    _logger.finer(
      'Creating schema class. for ${schemaObject.referenceURI} / $key',
    );
    if (schemaObject.enumerated?.isNotEmpty == true) {
      final e = _createEnum(componentName, schemaObject.enumerated!);
      return e;
    }
    final union = DiscriminatedUnion.of(componentName, schemaObject);
    final c = union != null
        ? _createUnionClass(componentName, schemaObject, union)
        : _createSchemaClass(
            componentName,
            schemaObject,
            isBaseClass: isBaseClass,
          );
    lb.body.add(c);

    return reference;
  }

  /// A Freezed factory per wire value. The discriminator is stored as the
  /// union key, so each factory takes only the remaining properties.
  Class _createUnionClass(
    String className,
    APISchemaObject obj,
    DiscriminatedUnion union,
  ) {
    requireFreezed();
    _unionNames.add(className);
    // freezed generates these for every union.
    final usedNames = {'fromJson', 'toJson', 'copyWith'};
    return Class((cb) {
      cb
        ..name = className
        ..sealed = true
        ..annotations.add(
          _freezedClass([], {'unionKey': literalString(union.propertyName)}),
        )
        ..mixins.add(refer('_\$${className.pascalCase}'))
        ..implements.add(_openApiContent)
        ..docs.addDartDoc(obj.description)
        ..constructors.add(
          Constructor(
            (cb) => cb
              ..constant = true
              ..name = '_',
          ),
        );
      for (final MapEntry(key: value, value: member)
          in union.variants.entries) {
        final name = dartEnumValueName(value, usedNames);
        final variantClassName = '$className${name.pascalCase}';
        final properties = {...member.properties}..remove(union.propertyName);
        final fields = _schemaFields(
          _componentNameFromReferenceUri(member.referenceURI) ??
              variantClassName,
          properties,
          member.required,
        );
        cb.constructors.add(
          Constructor(
            (cb) => cb
              ..factory = true
              ..constant = true
              ..name = name
              ..docs.addDartDoc(member.description)
              ..annotations.add(_freezedUnionValue([literalString(value)]))
              ..redirect = refer(variantClassName)
              ..optionalParameters.addAll(
                fields.entries.map(
                  (f) => Parameter(
                    (pb) => pb
                      ..name = f.value.name
                      ..type = f.value.type
                      ..annotations.addAll([
                        ...f.value.annotations,
                        ?(properties[f.key]?.defaultValue as Object?)
                            ?.let((dynamic it) => literal(it))
                            .let((e) => _default([e])),
                      ])
                      ..asRequired(this, member.required.contains(f.key))
                      ..named = true,
                  ),
                ),
              ),
          ),
        );
      }
      cb
        ..constructors.add(
          Constructor(
            (cb) => cb
              ..name = 'fromJson'
              ..factory = true
              ..requiredParameters.add(
                Parameter(
                  (pb) => pb
                    ..name = 'jsonMap'
                    ..type = refer('Map<String, dynamic>'),
                ),
              )
              ..lambda = true
              ..body = refer(
                '_\$${className}FromJson',
              ).call([refer('jsonMap')]).code,
          ),
        )
        ..methods.add(
          Method(
            (mb) => mb
              ..name = 'toString'
              ..returns = _typeString
              ..annotations.add(_override)
              ..lambda = true
              ..body = refer('toJson')([]).property('toString')([]).code,
          ),
        );
    });
  }

  Map<String, Field> _schemaFields(
    String className,
    Map<String, APISchemaObject> properties,
    List<String> required, {
    Set<String> override = const {},
  }) => properties.map(
    (key, e) => MapEntry(
      key,
      Field((fb) {
        // Avoid components and earlier inline types. The schema cache still
        // reuses the original reference for repeated visits to the same object.
        final helper = _availableName(
          '$className${key.pascalCase}',
          _reservedSchemaNames,
        );
        final fieldType = _toDartType(helper, e);
        fb
          ..addDartDoc(e.description)
          ..annotations.add(
            jsonKey([], {
              'name': literalString(key),
              if (!(e.isNullable ?? false)) ...{'includeIfNull': literalFalse},
              if (e.isNullable == true && required.contains(key)) ...{
                'required': literalTrue,
              },
            }),
          )
          ..annotations.addAll(override.contains(key) ? [_override] : [])
          ..name = key.camelCase
          ..modifier = FieldModifier.final$
          ..type = fieldType.asNullable(
            required.contains(key)
                ? e.isNullable == true
                : e.defaultValue == null,
          );
        if (fieldType == _apiUuid ||
            (fieldType is TypeReference &&
                fieldType.types.contains(_apiUuid))) {
          fb.annotations.add(_apiUuidJsonConverter([]));
        }
      }),
    ),
  );

  Class _createSchemaClass(
    String className,
    APISchemaObject obj, {
    bool isBaseClass = false,
  }) {
    var properties = obj.properties;
    final override = <String>{};
    // A copy: the base classes' required fields are added below, and the
    // model must not change.
    final required = [...obj.required];
    final implements = <Reference>[];

    // check for inheritance
    // open_api_forked 4 leaves the policy null when the schema has no
    // `additionalProperties`; 3.x used `restricted` without a schema, which
    // becomes `disallowed` below unless a base supplies a schema.
    APISchemaAdditionalPropertyPolicy? additionalPropertyPolicy =
        obj.additionalPropertyPolicy ??
        APISchemaAdditionalPropertyPolicy.restricted;
    var additionalPropertySchema = obj.additionalPropertySchema;
    for (final baseObj in obj.allOf) {
      implements.add(
        _schemaReference('${className}Base', baseObj, isBaseClass: true),
      );
      properties = {...baseObj.properties, ...properties};
      override.addAll(baseObj.properties.entries.map((e) => e.key));
      required.addAll(baseObj.required);
      // if the base object as "freeForm" property policy we need to expand it.
      if (baseObj.additionalPropertyPolicy ==
          APISchemaAdditionalPropertyPolicy.freeForm) {
        additionalPropertyPolicy = baseObj.additionalPropertyPolicy;
      } else {
        additionalPropertySchema ??= baseObj.additionalPropertySchema;
      }
    }
    // imho this is a bug.. if policy is "restricted" there has to be a schema.
    if (additionalPropertyPolicy ==
            APISchemaAdditionalPropertyPolicy.restricted &&
        additionalPropertySchema == null) {
      additionalPropertyPolicy = APISchemaAdditionalPropertyPolicy.disallowed;
    }
    final additionalPropertyType = switch ((
      additionalPropertyPolicy,
      additionalPropertySchema,
    )) {
      (null, _) => null,
      (APISchemaAdditionalPropertyPolicy.disallowed, _) => null,
      (APISchemaAdditionalPropertyPolicy.freeForm, _) => _referType(
        'Object',
        isNullable: true,
      ),
      (
        APISchemaAdditionalPropertyPolicy.restricted,
        final additionalPropertySchema?,
      ) =>
        _jsonValueType('${className}AddProp', additionalPropertySchema),
      (APISchemaAdditionalPropertyPolicy.restricted, null) =>
        throw UnimplementedError(
          '$obj has restricted `additionalProperties` but no schema assigned.',
        ),
    };

    final fields = _schemaFields(
      className,
      properties,
      required,
      override: override,
    );
    // ignore: avoid_function_literals_in_foreach_calls
    required.forEach((element) {
      if (fields[element] == null) {
        throw StateError(
          'Invalid required "$element" was not '
          'defined as property of $className',
        );
      }
    });

    final c = Class((cb) {
      Expression? toJsonExpression = refer('_\$${className}ToJson')([
        refer('this'),
      ]);
      Expression? fromJsonExpression = refer(
        '_\$${className}FromJson',
      ).call([refer('jsonMap')]);

      if (additionalPropertyType != null) {
        final encodeValue = switch ((
          additionalPropertyPolicy,
          additionalPropertySchema,
        )) {
          (APISchemaAdditionalPropertyPolicy.restricted, final schema?) =>
            _encodeJsonOrNull(schema, refer('value')),
          _ => null,
        };
        final additionalPropertiesJson = switch (encodeValue) {
          null => refer('_additionalProperties'),
          _ => refer('_additionalProperties').property('map')([
            Method(
              (mb) => mb
                ..lambda = true
                ..requiredParameters.addAll([
                  Parameter((pb) => pb..name = 'key'),
                  Parameter((pb) => pb..name = 'value'),
                ])
                ..body = refer('MapEntry')([refer('key'), encodeValue]).code,
            ).closure,
          ]),
        };
        toJsonExpression = refer('Map')
            .property('from')([additionalPropertiesJson])
            .cascade('addAll')([toJsonExpression]);
        fromJsonExpression =
            fromJsonExpression
                .cascade('_additionalProperties')
                .property('addEntries')([
              refer('jsonMap')
                  .property('entries')
                  .property('where')([
                    Method(
                      (mb) => mb
                        ..lambda = true
                        ..requiredParameters.add(
                          Parameter((pb) => pb..name = 'e'),
                        )
                        ..body =
                            literalConstSet(
                                  fields.entries
                                      .map((e) => literalString(e.key))
                                      .toSet(),
                                  _typeString,
                                )
                                .property('contains')([
                                  refer('e').property('key'),
                                ])
                                .negate()
                                .code,
                    ).closure,
                  ])
                  .let((e) {
                    if (additionalPropertyPolicy !=
                        APISchemaAdditionalPropertyPolicy.restricted) {
                      return e;
                    }
                    return e.property('map')([
                      Method(
                        (mb) => mb
                          ..lambda = true
                          ..requiredParameters.add(
                            Parameter((pb) => pb..name = 'e'),
                          )
                          ..body = refer('MapEntry')([
                            refer('e').property('key'),
                            _parseJson(
                              parentName: '${className}AddProp',
                              schema: additionalPropertySchema!,
                              expression: refer('e').property('value'),
                            ),
                          ]).code,
                      ).closure,
                    ]);
                  }),
            ]);
      }

      for (final requiredKey in required) {
        if (!fields.keys.contains(requiredKey)) {
          throw StateError(
            '$requiredKey defined as required for $className -'
            ' but no field found with that name.',
          );
        }
      }

      final isBaseClassX =
          isBaseClass ||
          (api.components?.schemas.values
                  .expand((obj) => obj.allOf)
                  .map(
                    (obj) => _componentNameFromReferenceUri(obj.referenceURI),
                  )
                  .contains(className) ??
              false);
      final useFreezed =
          additionalPropertyType == null && implements.isEmpty && !isBaseClassX;

      if (useFreezed) {
        requireFreezed();
        cb
          ..sealed = true
          ..annotations.add(_freezed)
          ..mixins.add(refer('_\$${className.pascalCase}'))
          ..constructors.add(
            Constructor(
              (cb) => cb
                ..constant = true
                ..name = '_',
            ),
          );
      } else {
        cb
          ..annotations.add(jsonSerializable([]))
          ..annotations.add(_apiUuidJsonConverter([]));
      }
      cb
        ..name = className
        ..implements.add(_openApiContent)
        ..implements.addAll(implements)
        ..docs.addDartDoc(obj.description)
        ..constructors.add(
          Constructor(
            (cb) {
              if (useFreezed) {
                cb
                  ..factory = true
                  ..redirect = refer('_${className.pascalCase}');
              }
              cb
                ..optionalParameters.addAll(
                  fields.entries.map(
                    (f) => Parameter(
                      (pb) {
                        if (useFreezed) {
                          pb
                            ..type = f.value.type
                            ..annotations.addAll([
                              ...f.value.annotations,
                              ?(properties[f.key]?.defaultValue as Object?)
                                  ?.let((dynamic it) => literal(it))
                                  .let((e) => _default([e])),
                            ])
                            ..toThis = false;
                        } else {
                          pb
                            ..defaultTo =
                                (properties[f.key]?.defaultValue as Object?)
                                    ?.let((dynamic it) => literal(it))
                                    .code
                            ..toThis = true;
                        }
                        pb
                          //            ..docs.addAll(f.docs)
                          ..name = f.value.name
                          // ..annotations.addAll(
                          //   f.value.type == _apiUuid
                          //       ? [_apiUuidJsonConverter([])]
                          //       : [],
                          // )
                          ..asRequired(this, required.contains(f.key))
                          ..named = true;
                      },
                    ),
                  ),
                )
                // TODO we should probably make additional properties immutable.
                ..constant = additionalPropertyType == null
                ..initializers.addAll(
                  useNullSafetySyntax
                      ? []
                      : required.map(
                          (e) => refer('assert')([
                            refer(fields[e]!.name).notEqualTo(literalNull),
                          ]).code,
                        ),
                );
            },
          ),
        )
        ..constructors.add(
          Constructor(
            (cb) => cb
              ..name = 'fromJson'
              ..factory = true
              ..requiredParameters.add(
                Parameter(
                  (pb) => pb
                    ..name = 'jsonMap'
                    ..type = refer('Map<String, dynamic>'),
                ),
              )
              ..lambda = true
              ..body = fromJsonExpression!.code,
            //              ..body = Block.of([
            //                InvokeExpression.newOf(
            //                  refer(schemaEntry.key),
            //                  [],
            //                  obj.properties.map((key, value) => MapEntry(
            //                      key,
            //                      refer('map')
            //                          .index(literalString(key))
            //                          .asA(_toDartType(value.type)))),
            //                  [],
            //                ).returned.statement,
            //              ]
            //            )
          ),
        );
      if (!useFreezed) {
        cb
          ..fields.addAll(fields.values)
          ..methods.add(
            Method(
              (mb) => mb
                ..name = 'toJson'
                ..returns = refer('Map<String, dynamic>')
                ..annotations.addAll(implements.isEmpty ? [] : [_override])
                ..lambda = true
                ..body = toJsonExpression!.code,
            ),
          );
      }
      //   //                ..methods.add(
      //   //                Method(
      //   //                (mb) => mb
      //   //        ..name = 'toJson'
      //   //        ..returns = refer('Map<String, dynamic>')
      //   //          ..lambda = true
      //   //          ..body = literalMap(
      //   //            obj.properties
      //   //                .map((key, value) => MapEntry(key, refer(key))),
      //   //            _typeString,
      //   //            refer('dynamic'),
      //   //          ).code,
      //   //      ),
      // )
      cb.methods.add(
        Method(
          (mb) => mb
            ..name = 'toString'
            ..returns = _typeString
            ..annotations.add(_override)
            ..lambda = true
            ..body = refer('toJson')([]).property('toString')([]).code,
        ),
      );

      if (additionalPropertyType != null) {
        cb.methods.add(
          Method(
            (mb) => mb
              ..type = MethodType.getter
              ..name = 'additionalProperties'
              ..returns = _referType(
                'Map',
                generics: [_typeString, additionalPropertyType],
              )
              ..lambda = true
              ..body = refer('_additionalProperties').code,
          ),
        );
        cb.fields.add(
          Field(
            (fb) => fb
              ..name = '_additionalProperties'
              ..type = _referType(
                'Map',
                generics: [_typeString, additionalPropertyType],
              )
              ..assignment = literalMap(
                {},
                _typeString,
                additionalPropertyType,
              ).code
              ..modifier = FieldModifier.final$,
          ),
        );
        cb.methods.add(
          Method(
            (mb) => mb
              ..name = 'operator[]='
              ..returns = refer('void')
              ..requiredParameters.add(
                Parameter(
                  (pb) => pb
                    ..name = 'key'
                    ..type = _typeString,
                ),
              )
              ..requiredParameters.add(
                Parameter(
                  (pb) => pb
                    ..name = 'value'
                    ..type = additionalPropertyType,
                ),
              )
              ..lambda = true
              ..body = refer(
                '_additionalProperties',
              ).index(refer('key')).assign(refer('value')).code,
          ),
        );
        cb.methods.add(
          Method(
            (mb) => mb
              ..name = 'operator[]'
              ..returns = additionalPropertyType.asNullable(true)
              ..requiredParameters.add(
                Parameter(
                  (pb) => pb
                    ..name = 'key'
                    ..type = _typeString,
                ),
              )
              ..lambda = true
              ..body = refer('_additionalProperties').index(refer('key')).code,
          ),
        );
      }
    });
    return c;
  }

  Reference _createEnum(String name, List<dynamic>? values) {
    return createdEnums.putIfAbsent(name, () {
      final enum_ = Enum((eb) {
        eb.annotations.add(jsonEnum([], {'alwaysCreate': literalTrue}));
        eb.name = name;
        if (values != null) {
          final usedNames = <String>{};
          eb.values.addAll(
            values
                .map(
                  (v) => EnumValue(
                    (ev) => ev
                      ..name = dartEnumValueName(v.toString(), usedNames)
                      ..annotations.add(
                        jsonValue([literalString(v.toString())]),
                      ),
                  ),
                )
                .toList(),
          );
        }
      });
      final enumExt = Extension(
        (eb) => eb
          ..name = '${name}Ext'
          ..on = refer(enum_.name)
          ..methods.add(
            Method(
              (mb) => mb
                ..name = 'fromName'
                ..static = true
                ..returns = refer(enum_.name)
                ..requiredParameters.add(
                  Parameter(
                    (p) => p
                      ..type = _typeString
                      ..name = 'name',
                  ),
                )
                ..body = $enumDecode([
                  refer(
                    '_\$${name}EnumMap',
                  ),
                  refer('name'),
                ]).returned.statement,
            ),
          )
          ..methods.add(
            Method(
              (mb) => mb
                ..type = MethodType.getter
                ..name = 'jsonValue'
                ..lambda = true
                ..returns = _typeString
                ..body =
                    refer(
                          '_\$${name}EnumMap',
                        )
                        .index(refer('this'))
                        .ifNullThen(
                          Method(
                            (m2) => m2
                              ..lambda = true
                              ..body = refer('StateError')([
                                literalString('Invalid enum.'),
                              ]).thrown.code,
                          ).closure.parenthesized([]),
                        )
                        .code,
            ),
          ),
      );
      lb.body.add(enum_);
      lb.body.add(enumExt);
      return refer(name);
    });
  }

  Reference _toDartType(String parent, APISchemaObject schema) {
    // OpenAPI 3.1 `type: [string, integer]`: any of those json values.
    if (schema.types.length > 1) {
      return refer('Object');
    }
    switch (schema.type ?? APIType.object) {
      case APIType.string:
        if (schema.enumerated != null && schema.enumerated!.isNotEmpty) {
          return _schemaReference(parent, schema);
        }
        if (schema.format == 'date-time') {
          return _typeDateTime;
        }
        if (schema.format == 'uuid') {
          return _apiUuid;
        }
        if (schema.format == 'binary') {
          return _uint8List;
        }
        return _typeString;
      case APIType.number:
        return refer('num');
      case APIType.integer:
        return refer('int');
      case APIType.boolean:
        return refer('bool');
      case APIType.array:
        final type = _toDartType(parent, _arrayItems(parent, schema));
        return _referType('List', generics: [type]);
      case APIType.object:
        return _schemaReference(parent, schema);
      //        return refer('dynamic');
    }
    // throw StateError(
    //     'Invalid type ${schema.type} - $schema - ${schema.referenceURI}');
  }

  Expression _securitySchemeReference(String name, APISecurityScheme value) {
    final schemaType = ArgumentError.checkNotNull(value.type);
    switch (schemaType) {
      case APISecuritySchemeType.http:
        assert(value.scheme == 'bearer');
        securitySchemesClass.fields.add(
          Field(
            (fb) => fb
              ..name = name.camelCase
              ..modifier = FieldModifier.final$
              ..static = true
              ..assignment = _securitySchemeHttp.newInstance([], {
                'scheme': _securitySchemeHttpScheme.property('bearer'),
              }).code,
          ),
        );
        return refer(securitySchemesClass.name!).property(name.camelCase);
      case APISecuritySchemeType.apiKey:
        final location = ArgumentError.checkNotNull(value.location);
        final valueName = ArgumentError.checkNotNull(value.name);
        securitySchemesClass.fields.add(
          Field(
            (fb) => fb
              ..name = name.camelCase
              ..modifier = FieldModifier.final$
              ..static = true
              ..assignment = _securitySchemeApiKey.newInstance([], {
                'name': literalString(value.name!),
                'readFromRequest': Method(
                  (mb) => mb
                    ..requiredParameters.add(
                      Parameter(
                        (pb) => pb
                          ..name = 'request'
                          ..type = _openApiRequest,
                      ),
                    )
                    ..body = _readFromRequest(location, valueName).code,
                ).closure,
                'writeToRequest': Method(
                  (mb) => mb
                    ..requiredParameters.add(
                      Parameter(
                        (pb) => pb
                          ..name = 'request'
                          ..type = _openApiClientRequest,
                      ),
                    )
                    ..requiredParameters.add(
                      Parameter(
                        (pb) => pb
                          ..name = 'value'
                          ..type = _typeString,
                      ),
                    )
                    ..body = _writeToRequest(
                      refer('request'),
                      location,
                      valueName,
                      literalList([refer('value')]),
                    ).code,
                ).closure,
              }).code,
          ),
        );
        return refer(securitySchemesClass.name!).property(name.camelCase);
      // oauth2 and openIdConnect, and a missing or unknown type.
      default:
        throw StateError('Unsupported security scheme ${value.type}');
    }
    // throw StateError(
    //     'Should not happen - unsupported security scheme ${value.type}');
  }

  /// The dart type of a json value described by [schema].
  ///
  /// Unlike [_toDartType] this honors `nullable`, which a json value can be on
  /// its own, outside of an object property.
  Reference _jsonValueType(String parent, APISchemaObject schema) {
    final type = switch (schema.type) {
      APIType.array => _referType(
        'List',
        generics: [_jsonValueType(parent, _arrayItems(parent, schema))],
      ),
      _ => _toDartType(parent, schema),
    };
    return type.asNullable(schema.isNullable == true);
  }

  /// The name for types created inline for a response body [schema].
  ///
  /// Primitive bodies (inline enums) have always been named without the
  /// status code. The code is only added if another response of the operation
  /// already took that name, so existing names stay stable.
  String _responseBodyTypeName(
    String responseClassName,
    String codeName,
    APISchemaObject schema,
  ) {
    final withCode = '${responseClassName}Body$codeName';
    final type = schema.type ?? APIType.object;
    if (type == APIType.object || type == APIType.array) {
      return withCode;
    }
    final name = '${responseClassName}Body';
    final taken = createdSchema.entries.any(
      (e) => e.value.symbol == name && !identical(e.key, schema),
    );
    return taken ? withCode : name;
  }

  /// The `items` of the array [schema], which the spec requires.
  APISchemaObject _arrayItems(String parent, APISchemaObject schema) =>
      schema.items ??
      (throw ArgumentError('$parent: `type: array` requires `items`.'));

  /// Decodes [expression], a value as returned by `json.decode`, into the
  /// [_jsonValueType] of [schema].
  ///
  /// [parentName] must be the name the type was created with, so inline enums
  /// and classes resolve to the same reference.
  Expression _parseJson({
    required String parentName,
    required APISchemaObject schema,
    required Expression expression,
  }) {
    if (schema.isNullable != true || schema.types.length > 1) {
      // Multi-type schemas handle nullability in the cast below.
      return _parseJsonNonNull(parentName, schema, expression);
    }
    if (expression is Reference) {
      return expression
          .equalTo(literalNull)
          .conditional(
            literalNull,
            _parseJsonNonNull(parentName, schema, expression),
          );
    }
    // Bind the value to a parameter, so it is not evaluated twice.
    return Method(
      (mb) => mb
        ..lambda = true
        ..requiredParameters.add(
          Parameter(
            (pb) => pb
              ..name = 'v'
              ..type = refer('Object?'),
          ),
        )
        ..body = _parseJson(
          parentName: parentName,
          schema: schema,
          expression: refer('v'),
        ).code,
    ).closure.parenthesized.call([expression]);
  }

  Expression _parseJsonNonNull(
    String parentName,
    APISchemaObject schema,
    Expression expression,
  ) {
    // A non-nullable OpenAPI 3.1 type array requires Object even when the
    // decoder returns dynamic. Nullable arrays already accept any JSON value.
    if (schema.types.length > 1) {
      return schema.isNullable == true
          ? expression
          : expression.asA(refer('Object'));
    }
    return switch (schema.type ?? APIType.object) {
      APIType.number => expression.asA(refer('num')),
      APIType.integer => expression.asA(_typeInteger),
      APIType.boolean => expression.asA(refer('bool')),
      APIType.string when schema.format == 'binary' => throw UnsupportedError(
        '$parentName: `format: binary` is not supported in json bodies. '
        'Use `format: byte` for base64 encoded data, '
        'or a binary content type like application/octet-stream.',
      ),
      APIType.string => _decodeStringType(
        schema: schema,
        asString: expression.asA(_typeString),
        type: _toDartType(parentName, schema),
      ),
      APIType.array =>
        expression
            .asA(_referType('List', generics: [refer('dynamic')]))
            .property('map')([
              Method(
                (mb) => mb
                  ..lambda = true
                  ..requiredParameters.add(Parameter((pb) => pb..name = 'e'))
                  ..body = _parseJson(
                    parentName: parentName,
                    schema: _arrayItems(parentName, schema),
                    expression: refer('e'),
                  ).code,
              ).closure,
            ])
            .property('toList')([]),
      APIType.object => _toDartType(parentName, schema).newInstanceNamed(
        'fromJson',
        [
          expression.asA(
            _referType('Map', generics: [_typeString, refer('dynamic')]),
          ),
        ],
      ),
    };
  }

  /// Makes [value], of the [_jsonValueType] of [schema], encodable by
  /// `json.encode`.
  ///
  /// Generated classes and `ApiUuid` work as they are, since json encoding
  /// falls back to their `toJson()`. Enums and `DateTime` have no such method,
  /// so they have to be converted explicitly, also inside lists.
  Expression _encodeJson(APISchemaObject schema, Expression value) =>
      _encodeJsonOrNull(schema, value) ?? value;

  /// Like [_encodeJson], but returns `null` if [value] needs no conversion.
  Expression? _encodeJsonOrNull(APISchemaObject schema, Expression value) {
    final property = schema.isNullable == true
        ? value.nullSafeProperty
        : value.property;
    switch (schema.type) {
      case APIType.string when schema.enumerated?.isNotEmpty == true:
        return property('jsonValue');
      case APIType.string when schema.format == 'date-time':
        return property('toIso8601String')([]);
      case APIType.array:
        final item = switch (schema.items) {
          final itemSchema? => _encodeJsonOrNull(itemSchema, refer('e')),
          null => null,
        };
        if (item == null) {
          return null;
        }
        return property('map')([
          Method(
            (mb) => mb
              ..lambda = true
              ..requiredParameters.add(Parameter((pb) => pb..name = 'e'))
              ..body = item.code,
          ).closure,
        ]).property('toList')([]);
      default:
        return null;
    }
  }

  Expression _decodeStringType({
    required APISchemaObject schema,
    required Expression asString,
    required Reference type,
  }) {
    if (schema.format == 'uuid') {
      assert(type == _apiUuid);
      return _apiUuid.newInstanceNamed('parse', [asString]);
    } else if (schema.enumerated?.isNotEmpty == true) {
      final paramEnumType = type;
      return refer('${paramEnumType.symbol!}Ext').property('fromName')([
        asString,
      ]);
    } else if (type == _typeDateTime) {
      return _typeDateTime.property('parse')([asString]);
    } else if (type != _typeString) {
      throw StateError('Unsupported paramType for string $type');
    }
    return asString;
  }

  Expression _decodeParameterFrom({
    required String parentName,
    required APISchemaObject? schema,
    required Reference type,
    required Expression expression,
  }) {
    if (schema == null) {
      throw ArgumentError('schema must not be null');
    }
    if (schema.types.length > 1) {
      throw UnsupportedError(
        'Parameters with several types '
        '(${schema.types.map((t) => t.jsonValue).join(', ')}) '
        'are not supported.',
      );
    }
    final schemaType = ArgumentError.checkNotNull(
      schema.type,
      'param.schema.type',
    );
    switch (schemaType) {
      case APIType.string:
        final asString = refer('paramToString')([expression]);
        return _decodeStringType(
          schema: schema,
          asString: asString,
          type: type,
        );
      case APIType.number:
        return refer('paramToNum')([expression]);
      case APIType.integer:
        return refer('paramToInt')([expression]);
      case APIType.boolean:
        return refer('paramToBool')([expression]);
      case APIType.array:
        // if (![APIType.string, APIType.number, APIType.integer, APIType.]
        //     .contains(schema.items!.type)) {
        //   throw ArgumentError(
        //       'Unsupported array item type ${schema.items?.type}');
        // }
        if (schema.items!.enumerated != null &&
            schema.items!.enumerated!.isNotEmpty) {
          final paramEnumType = (type as TypeReference).types.first;
          return expression
              .property('map')([
                Method(
                  (mb) => mb
                    ..lambda = true
                    ..requiredParameters.add(Parameter((pb) => pb..name = 'e'))
                    ..body = refer(
                      '${paramEnumType.symbol!}Ext',
                    ).property('fromName')([refer('e')]).code,
                ).closure,
              ])
              .property('toList')([]);
        } else if (schema.items case final itemSchema?) {
          checkState(itemSchema.type == APIType.string);
          if (itemSchema.enumerated != null &&
              itemSchema.enumerated!.isNotEmpty) {
            return expression.property('map')([
              Method(
                (mb) => mb
                  ..lambda = true
                  ..requiredParameters.add(Parameter((pb) => pb..name = 'e'))
                  ..body = refer('e').property('name').code,
              ).closure,
            ]);
          } else {
            final itemType = switch (type) {
              final TypeReference type => type.types.first,
              _ => type,
            };
            return expression
                .property('map')([
                  Method(
                    (mb) => mb
                      ..lambda = true
                      ..requiredParameters.add(
                        Parameter((pb) => pb..name = 'e'),
                      )
                      ..body = _decodeParameterFrom(
                        parentName: parentName,
                        schema: itemSchema,
                        type: itemType,
                        expression: literalList([refer('e')]),
                      ).code,
                  ).closure,
                ])
                .property('toList')([]);
          }
          // return expression;
          // final itemType = _toDartType('${parentName}ListItem', itemSchema);
          // return expression
          //     .property('map')([
          //       Method(
          //         (mb) => mb
          //           ..lambda = true
          //           ..requiredParameters.add(Parameter((pb) => pb..name = 'e'))
          //           ..body = _decodeParameterFrom(
          //                   parentName: '${parentName}ListItem',
          //                   schema: itemSchema,
          //                   type: itemType,
          //                   expression: refer('e'))
          //               .code,
          //       ).closure
          //     ])
          //     .property('toList')([]);
        }
        return expression;
      case APIType.object:
        return type.property('fromJson')([expression]);
      // return expression;
      // default:
      //   throw StateError('Invalid schema type $schemaType');
    }
  }

  Expression _encodeParameter({
    APISchemaObject? schema,
    required Reference type,
    required Expression expression,
    required bool isRequired,
    required bool explode,
  }) {
    if (schema == null) {
      throw ArgumentError('schema');
    }
    if (schema.types.length > 1) {
      throw UnsupportedError(
        'Parameters with several types '
        '(${schema.types.map((t) => t.jsonValue).join(', ')}) '
        'are not supported.',
      );
    }
    final schemaType = ArgumentError.checkNotNull(
      schema.type,
      'param.schema.type',
    );
    switch (schemaType) {
      case APIType.string:
        if (schema.format == 'uuid') {
          assert(type == _apiUuid);
          if (isRequired) {
            expression = expression.property('encodeToString')([]);
          } else {
            expression = expression.nullSafeProperty('encodeToString')([]);
          }
        } else if (schema.enumerated?.isNotEmpty == true) {
          if (isRequired) {
            expression = expression.property('jsonValue');
          } else {
            expression = expression.nullSafeProperty('jsonValue');
          }
        } else if (type == _typeDateTime) {
          if (isRequired) {
            expression = expression.property('toIso8601String')([]);
          } else {
            expression = expression.nullSafeProperty('toIso8601String')([]);
          }
        } else if (type != _typeString) {
          // TODO not sure if this makes sense, maybe we should just
          //      use `toString`?
          throw StateError(
            'encodeParameter: Unsupported paramType for string $type',
          );
        }
        return refer('encodeString')([expression]);
      case APIType.number:
        return refer('encodeNum')([expression]);
      case APIType.integer:
        return refer('encodeInt')([expression]);
      case APIType.boolean:
        return refer('encodeBool')([expression]);
      case APIType.array:
        checkState(schema.items!.type == APIType.string);
        final propertyAccess = isRequired
            ? expression.property
            : expression.nullSafeProperty;
        if (schema.items!.enumerated != null &&
            schema.items!.enumerated!.isNotEmpty) {
          return propertyAccess('map')([
            Method(
              (mb) => mb
                ..lambda = true
                ..requiredParameters.add(Parameter((pb) => pb..name = 'e'))
                ..body = refer('e').property('name').code,
            ).closure,
          ]);
        } else {
          final itemType = switch (type) {
            final TypeReference type => type.types.first,
            _ => type,
          };
          return propertyAccess('expand')([
            Method(
              (mb) => mb
                ..lambda = true
                ..requiredParameters.add(Parameter((pb) => pb..name = 'e'))
                ..body = _encodeParameter(
                  schema: schema.items,
                  type: itemType,
                  expression: refer('e'),
                  isRequired: true,
                  // TODO support explode true/false
                  explode: explode,
                ).code,
            ).closure,
          ]);
        }
      case APIType.object:
        return expression;
    }
  }
}

class OpenApiCodeBuilderUtils {
  static Map<String, dynamic>? _loadYaml(String source) {
    final dynamic tmp = loadYaml(source) as dynamic;
    // return json.decode(json.encode(tmp)) as Map<String, dynamic>?;
    try {
      final encoded = json.encode(
        tmp,
        toEncodable: (dynamic obj) {
          if (obj is YamlMap) {
            return obj.value.map<String, dynamic>((dynamic key, dynamic value) {
              final String k;
              if (key is String) {
                k = key;
              } else if (key is num) {
                k = key.toString();
              } else {
                throw JsonUnsupportedObjectError(
                  'Key for map must be String (or number). Got: $key (${key.runtimeType})',
                );
              }
              return MapEntry<String, dynamic>(k, value);
            });
            // for (final key in obj.value.keys) {
            //   if (key is! String) {
            //     _logger.severe(
            //         'YamlMap contains key which is not a string?! $key (${key.runtimeType})');
            //   }
            // }
            // return obj.value;
          }
          // Preserve json.encode's dynamic toJson protocol for non-YAML values.
          // ignore: avoid_dynamic_calls
          return obj.toJson();
        },
      );
      return json.decode(encoded) as Map<String, dynamic>?;
    } on JsonUnsupportedObjectError catch (e, stackTrace) {
      _logger.severe(
        'Error converting yaml tree to map objects.',
        e.cause ?? e,
        stackTrace,
      );
      rethrow;
    }
  }

  static APIDocument loadApiFromYaml(String yamlSource) {
    final decoded = _loadYaml(yamlSource)!;
    final api = APIDocument.fromMap(
      Map<String, dynamic>.from(decoded.cast<String, dynamic>()),
    );
    return api;
  }

  static String formatLibrary(
    Library library, {
    bool orderDirectives = false,
    required bool useNullSafetySyntax,
  }) {
    final emitter = DartEmitter(
      allocator: CustomAllocator(),
      orderDirectives: orderDirectives,
      useNullSafetySyntax: useNullSafetySyntax,
    );
    final libraryOutput =
        DartFormatter(
          languageVersion: DartFormatter.latestLanguageVersion,
        ).format(
          '// GENERATED CODE - DO NOT MODIFY BY HAND\n\n\n'
          '// ignore_for_file: prefer_initializing_formals, library_private_types_in_public_api, annotate_overrides, sort_unnamed_constructors_first, unnecessary_import\n\n'
          '${library.accept(emitter)}\n\n',
          // 'T _throwStateError<T>(String message) => throw StateError(message);\n\n',
        );
    return libraryOutput;
  }
}

class OpenApiCodeBuilder extends Builder {
  OpenApiCodeBuilder({
    this.orderDirectives = false,
    required this.useNullSafetySyntax,
    this.generateProvider = false,
    this.providerNamePrefix = '',
    this.ignoreSecuritySchemes = false,
  });

  final bool generateProvider;
  final bool orderDirectives;
  final bool useNullSafetySyntax;
  final String providerNamePrefix;
  final bool ignoreSecuritySchemes;

  @override
  FutureOr<void> build(BuildStep buildStep) async {
    final inputId = buildStep.inputId;
    //    final outputId = AssetId.resolve('./generated/${inputId.pathSegments.last}',
    //            from: inputId)
    //        .changeExtension('.dart');
    final outputId = inputId.changeExtension('.dart');
    final source = await buildStep.readAsString(inputId);
    checkArgument(inputId.pathSegments.last.endsWith('.openapi.yaml'));
    final inputIdBasename = inputId.pathSegments.last.replaceAll(
      '.openapi.yaml',
      '',
    );
    OpenApiCodeBuilderUtils.loadApiFromYaml(source);
    final api = OpenApiCodeBuilderUtils.loadApiFromYaml(source);

    final baseName =
        api.info!.extensions['x-dart-name'] as String? ??
        inputIdBasename.pascalCase;

    final l = OpenApiLibraryGenerator(
      api,
      baseName: baseName,
      partFileName: outputId.changeExtension('.g.dart').pathSegments.last,
      freezedPartFileName: outputId
          .changeExtension('.freezed.dart')
          .pathSegments
          .last,
      useNullSafetySyntax: useNullSafetySyntax,
      generateProvider: generateProvider,
      providerNamePrefix: providerNamePrefix,
      ignoreSecuritySchemes: ignoreSecuritySchemes,
    ).generate();

    final libraryOutput = OpenApiCodeBuilderUtils.formatLibrary(
      l,
      orderDirectives: true,
      useNullSafetySyntax: useNullSafetySyntax,
    );
    //    print(DartFormatter().format('${l.accept(emitter)}'));
    //    print('inputId: $inputId / outputId: $outputId');
    await buildStep.writeAsString(outputId, libraryOutput);
  }

  @override
  Map<String, List<String>> get buildExtensions => {
    '.openapi.yaml': ['.openapi.dart'],
  };
}

TypeReference _referType(
  String name, {
  String? url,
  List<Reference>? generics,
  bool? isNullable,
}) => TypeReference(
  (trb) => trb
    ..symbol = name
    ..url = url
    ..isNullable = isNullable
    ..types.addAll(generics ?? []),
);

extension on Reference {
  Reference addGenerics(Reference type) {
    final baseTypes = this is TypeReference
        ? (this as TypeReference).types
        : null;
    return TypeReference(
      (trb) => trb
        ..symbol = symbol
        ..url = url
        ..types.addAll([...?baseTypes, type]),
    );
  }

  Reference asNullable(bool isNullable) {
    if (!isNullable) {
      return this;
    }
    return ((type as TypeReference).toBuilder()..isNullable = true).build();
  }
}

extension on ListBuilder<String> {
  static final lineBreak = RegExp('[\r\n]');

  /// adds the given helpText as `docs` if it is not null.
  void addDartDoc(String? helpText, {String? prefix}) {
    if (helpText != null) {
      for (final (index, line) in helpText.split(lineBreak).indexed) {
        add(['///', ?(index == 0 ? prefix : null), line].join(' '));
      }
    }
  }
}

extension on FieldBuilder {
  /// adds the given helpText as `docs` if it is not null.
  void addDartDoc(String? helpText, {String? prefix}) =>
      docs.addDartDoc(helpText, prefix: prefix);
}

extension on MethodBuilder {
  /// adds the given helpText as `docs` if it is not null.
  void addDartDoc(String? helpText, {String? prefix}) =>
      docs.addDartDoc(helpText, prefix: prefix);
}

extension on ParameterBuilder {
  void asRequired(OpenApiLibraryGenerator generator, [bool isRequired = true]) {
    if (generator.useNullSafetySyntax) {
      required = isRequired;
    } else if (isRequired) {
      annotations.add(generator._required);
    }
  }
}

extension DynamicExt<T> on dynamic {
  R let<R>(R Function(dynamic that) op) => op(this);
}

extension ObjectExt<T> on T {
  T? takeIf(bool Function(T that) predicate) => predicate(this) ? this : null;

  R let<R>(R Function(T that) op) => op(this);
}

/// Dart keywords which can't be used as an identifier at all, plus the members
/// which are implicitly declared on every enum and would therefore conflict
/// with an enum value of the same name.
const _dartReservedNames = {
  'assert',
  'break',
  'case',
  'catch',
  'class',
  'const',
  'continue',
  'default',
  'do',
  'else',
  'enum',
  'extends',
  'false',
  'final',
  'finally',
  'for',
  'if',
  'in',
  'is',
  'new',
  'null',
  'rethrow',
  'return',
  'super',
  'switch',
  'this',
  'throw',
  'true',
  'try',
  'var',
  'void',
  'while',
  'with',
  // implicitly declared enum members.
  'hashCode',
  'index',
  'noSuchMethod',
  'runtimeType',
  'toString',
  'values',
};

final _invalidIdentifierChars = RegExp(r'[^A-Za-z0-9_$]');
final _identifierStart = RegExp(r'^[A-Za-z_$]');

/// Converts an openapi enum value into a valid dart identifier.
///
/// [usedNames] collects the names already generated for the same enum, so that
/// values which only differ in characters dropped by the camel casing (e.g.
/// `a-b` and `a.b`) don't end up as duplicate enum values.
String dartEnumValueName(String value, Set<String> usedNames) {
  var name = value.camelCase.replaceAll(_invalidIdentifierChars, '');
  if (!_identifierStart.hasMatch(name)) {
    // empty, or starting with a digit (e.g. `2xx`).
    name = '\$$name';
  }
  if (_dartReservedNames.contains(name)) {
    name = '$name\$';
  }
  var candidate = name;
  for (var i = 2; !usedNames.add(candidate); i++) {
    candidate = '$name\$$i';
  }
  return candidate;
}

Block ifStatement(Expression conditional, Code body, {Code? elseCode}) =>
    Block.of([
      const Code('if ('),
      conditional.code,
      const Code(') {'),
      body,
      if (elseCode != null) ...[const Code('} else {'), elseCode],
      const Code('}'),
    ]);
