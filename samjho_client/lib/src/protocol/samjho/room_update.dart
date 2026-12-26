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
import 'package:samjho_client/src/protocol/protocol.dart' as _it5oc8qd;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../samjho/caption_view.dart' as _ire7zdt5;

/// A live change pushed to every screen in a class.
abstract class RoomUpdate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomUpdate._({
    required this.kind,
    this.caption,
    this.seq,
    this.lost,
    this.lostTotal,
    this.languages,
    this.status,
    this.message,
  });

  factory RoomUpdate({
    required String kind,
    _ire7zdt5.CaptionView? caption,
    int? seq,
    int? lost,
    int? lostTotal,
    List<String>? languages,
    String? status,
    String? message,
  }) = _RoomUpdateImpl;

  factory RoomUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomUpdate(
      kind: jsonSerialization['kind'] as String,
      caption: jsonSerialization['caption'] == null
          ? null
          : _it5oc8qd.Protocol().deserialize<_ire7zdt5.CaptionView>(
              jsonSerialization['caption'],
            ),
      seq: jsonSerialization['seq'] as int?,
      lost: jsonSerialization['lost'] as int?,
      lostTotal: jsonSerialization['lostTotal'] as int?,
      languages: jsonSerialization['languages'] == null
          ? null
          : _it5oc8qd.Protocol().deserialize<List<String>>(
              jsonSerialization['languages'],
            ),
      status: jsonSerialization['status'] as String?,
      message: jsonSerialization['message'] as String?,
    );
  }

  /// caption, lost, languages, status, recap, notice
  String kind;

  _ire7zdt5.CaptionView? caption;

  int? seq;

  int? lost;

  int? lostTotal;

  List<String>? languages;

  String? status;

  String? message;

  /// Returns a shallow copy of this [RoomUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomUpdate copyWith({
    String? kind,
    _ire7zdt5.CaptionView? caption = const _UndefinedRoomUpdate$caption(),
    int? seq,
    int? lost,
    int? lostTotal,
    List<String>? languages = const _isc.$UndefinedList<String>(),
    String? status,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomUpdate',
      'kind': kind,
      if (caption != null) 'caption': caption?.toJson(),
      if (seq != null) 'seq': seq,
      if (lost != null) 'lost': lost,
      if (lostTotal != null) 'lostTotal': lostTotal,
      if (languages != null) 'languages': languages?.toJson(),
      if (status != null) 'status': status,
      if (message != null) 'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomUpdate',
      'kind': kind,
      if (caption != null) 'caption': caption?.toJsonForProtocol(),
      if (seq != null) 'seq': seq,
      if (lost != null) 'lost': lost,
      if (lostTotal != null) 'lostTotal': lostTotal,
      if (languages != null) 'languages': languages?.toJson(),
      if (status != null) 'status': status,
      if (message != null) 'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedRoomUpdate$caption extends _isc.UndefinedSentinel
    implements _ire7zdt5.CaptionView {
  const _UndefinedRoomUpdate$caption();
}

class _RoomUpdateImpl extends RoomUpdate {
  _RoomUpdateImpl({
    required String kind,
    _ire7zdt5.CaptionView? caption,
    int? seq,
    int? lost,
    int? lostTotal,
    List<String>? languages,
    String? status,
    String? message,
  }) : super._(
         kind: kind,
         caption: caption,
         seq: seq,
         lost: lost,
         lostTotal: lostTotal,
         languages: languages,
         status: status,
         message: message,
       );

  /// Returns a shallow copy of this [RoomUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomUpdate copyWith({
    String? kind,
    _ire7zdt5.CaptionView? caption = const _UndefinedRoomUpdate$caption(),
    Object? seq = _Undefined,
    Object? lost = _Undefined,
    Object? lostTotal = _Undefined,
    List<String>? languages = const _isc.$UndefinedList<String>(),
    Object? status = _Undefined,
    Object? message = _Undefined,
  }) {
    return RoomUpdate(
      kind: kind ?? this.kind,
      caption: caption is _isc.UndefinedSentinel
          ? this.caption?.copyWith()
          : caption,
      seq: seq is int? ? seq : this.seq,
      lost: lost is int? ? lost : this.lost,
      lostTotal: lostTotal is int? ? lostTotal : this.lostTotal,
      languages: languages is _isc.UndefinedSentinel
          ? this.languages?.map((e0) => e0).toList()
          : languages,
      status: status is String? ? status : this.status,
      message: message is String? ? message : this.message,
    );
  }
}
