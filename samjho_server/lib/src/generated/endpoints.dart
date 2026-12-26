/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:typed_data' as _idt;
import 'package:serverpod/serverpod.dart' as _is;
import '../samjho/lesson_endpoint.dart' as _icjqbss0;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'lesson': _icjqbss0.LessonEndpoint()
        ..initialize(
          server,
          'lesson',
          null,
        ),
    };
    connectors['lesson'] = _is.EndpointConnector(
      name: 'lesson',
      endpoint: endpoints['lesson']!,
      methodConnectors: {
        'createClass': _is.MethodConnector(
          name: 'createClass',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['lesson'] as _icjqbss0.LessonEndpoint).createClass(
                    session,
                    params['title'],
                  ),
        ),
        'getClass': _is.MethodConnector(
          name: 'getClass',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['lesson'] as _icjqbss0.LessonEndpoint).getClass(
                    session,
                    params['code'],
                  ),
        ),
        'pickLanguage': _is.MethodConnector(
          name: 'pickLanguage',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'lang': _is.ParameterDescription(
              name: 'lang',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['lesson'] as _icjqbss0.LessonEndpoint)
                  .pickLanguage(
                    session,
                    params['code'],
                    params['lang'],
                  ),
        ),
        'typeLine': _is.MethodConnector(
          name: 'typeLine',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'teacherKey': _is.ParameterDescription(
              name: 'teacherKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['lesson'] as _icjqbss0.LessonEndpoint).typeLine(
                    session,
                    params['code'],
                    params['teacherKey'],
                    params['text'],
                  ),
        ),
        'lost': _is.MethodConnector(
          name: 'lost',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'studentId': _is.ParameterDescription(
              name: 'studentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'seq': _is.ParameterDescription(
              name: 'seq',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['lesson'] as _icjqbss0.LessonEndpoint).lost(
                session,
                params['code'],
                params['studentId'],
                params['seq'],
              ),
        ),
        'endClass': _is.MethodConnector(
          name: 'endClass',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'teacherKey': _is.ParameterDescription(
              name: 'teacherKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['lesson'] as _icjqbss0.LessonEndpoint).endClass(
                    session,
                    params['code'],
                    params['teacherKey'],
                  ),
        ),
        'makeRecap': _is.MethodConnector(
          name: 'makeRecap',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'teacherKey': _is.ParameterDescription(
              name: 'teacherKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['lesson'] as _icjqbss0.LessonEndpoint).makeRecap(
                    session,
                    params['code'],
                    params['teacherKey'],
                  ),
        ),
        'getRecap': _is.MethodConnector(
          name: 'getRecap',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'lang': _is.ParameterDescription(
              name: 'lang',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['lesson'] as _icjqbss0.LessonEndpoint).getRecap(
                    session,
                    params['code'],
                    params['lang'],
                  ),
        ),
        'startDemo': _is.MethodConnector(
          name: 'startDemo',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['lesson'] as _icjqbss0.LessonEndpoint)
                  .startDemo(session),
        ),
        'watch': _is.MethodStreamConnector(
          name: 'watch',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['lesson'] as _icjqbss0.LessonEndpoint).watch(
                session,
                params['code'],
              ),
        ),
        'teach': _is.MethodStreamConnector(
          name: 'teach',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'teacherKey': _is.ParameterDescription(
              name: 'teacherKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {
            'audio': _is.StreamParameterDescription<_idt.ByteData>(
              name: 'audio',
              nullable: false,
            ),
          },
          returnType: _is.MethodStreamReturnType.voidType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['lesson'] as _icjqbss0.LessonEndpoint).teach(
                session,
                params['code'],
                params['teacherKey'],
                streamParams['audio']!.cast<_idt.ByteData>(),
              ),
        ),
      },
    );
  }
}
