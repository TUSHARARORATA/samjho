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
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:samjho_client/src/protocol/samjho/class_created.dart'
    as _i9aoa9ap;
import 'package:samjho_client/src/protocol/samjho/recap_point.dart'
    as _i0fry5l7;
import 'package:samjho_client/src/protocol/samjho/room_info.dart' as _iobvsdic;
import 'package:samjho_client/src/protocol/samjho/room_update.dart'
    as _i61huc9z;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// A live class: the teacher speaks, every student reads it in their own
/// language, and anonymous "I'm lost" taps show the teacher where the room
/// got confused.
/// {@category Endpoint}
class EndpointLesson extends _isc.EndpointRef {
  EndpointLesson(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'lesson';

  /// Starts a class and returns its join code and the teacher's key.
  _ida.Future<_i9aoa9ap.ClassCreated> createClass(String title) =>
      caller.callServerEndpoint<_i9aoa9ap.ClassCreated>(
        'lesson',
        'createClass',
        {'title': title},
      );

  /// Everything a screen needs on first load.
  _ida.Future<_iobvsdic.RoomInfo> getClass(String code) =>
      caller.callServerEndpoint<_iobvsdic.RoomInfo>(
        'lesson',
        'getClass',
        {'code': code},
      );

  /// A student picks their language; new languages are added to the class.
  _ida.Future<List<String>> pickLanguage(
    String code,
    String lang,
  ) => caller.callServerEndpoint<List<String>>(
    'lesson',
    'pickLanguage',
    {
      'code': code,
      'lang': lang,
    },
  );

  /// Live updates for one class: new captions, lost taps, status, recap.
  _ida.Stream<_i61huc9z.RoomUpdate> watch(String code) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i61huc9z.RoomUpdate>,
        _i61huc9z.RoomUpdate
      >(
        'lesson',
        'watch',
        {'code': code},
        {},
      );

  /// The teacher's microphone: 16 kHz mono PCM16 audio, streamed live.
  /// An empty packet means "stopped speaking" (sent by the app on Stop, so
  /// the call ends cleanly even if the connection does not close the
  /// stream). Returns when every queued line is captioned.
  _ida.Future<void> teach(
    String code,
    String teacherKey,
    _ida.Stream<_idt.ByteData> audio,
  ) => caller.callStreamingServerEndpoint<_ida.Future<void>, void>(
    'lesson',
    'teach',
    {
      'code': code,
      'teacherKey': teacherKey,
    },
    {'audio': audio},
  );

  /// The teacher types a line instead of speaking (noisy room, no mic).
  _ida.Future<void> typeLine(
    String code,
    String teacherKey,
    String text,
  ) => caller.callServerEndpoint<void>(
    'lesson',
    'typeLine',
    {
      'code': code,
      'teacherKey': teacherKey,
      'text': text,
    },
  );

  /// A student taps "I'm lost" while reading line [seq]. Anonymous: the
  /// student id is a random id kept in their browser.
  _ida.Future<void> lost(
    String code,
    String studentId,
    int seq,
  ) => caller.callServerEndpoint<void>(
    'lesson',
    'lost',
    {
      'code': code,
      'studentId': studentId,
      'seq': seq,
    },
  );

  /// Ends the class and builds the recap of the moments students got lost.
  _ida.Future<void> endClass(
    String code,
    String teacherKey,
  ) => caller.callServerEndpoint<void>(
    'lesson',
    'endClass',
    {
      'code': code,
      'teacherKey': teacherKey,
    },
  );

  /// Builds (or rebuilds) the recap. Safe to call again if the AI was busy.
  _ida.Future<void> makeRecap(
    String code,
    String teacherKey,
  ) => caller.callServerEndpoint<void>(
    'lesson',
    'makeRecap',
    {
      'code': code,
      'teacherKey': teacherKey,
    },
  );

  /// The recap in one language (falls back to English).
  _ida.Future<List<_i0fry5l7.RecapPoint>?> getRecap(
    String code,
    String lang,
  ) => caller.callServerEndpoint<List<_i0fry5l7.RecapPoint>?>(
    'lesson',
    'getRecap',
    {
      'code': code,
      'lang': lang,
    },
  );

  /// Starts a private copy of a recorded real class and replays it live, so
  /// anyone can watch Samjho work without a microphone. Uses no AI calls.
  _ida.Future<_i9aoa9ap.ClassCreated> startDemo() =>
      caller.callServerEndpoint<_i9aoa9ap.ClassCreated>(
        'lesson',
        'startDemo',
        {},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointLesson lesson = EndpointLesson(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {'lesson': lesson};

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
