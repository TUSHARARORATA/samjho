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

/// One spoken line, transcribed and translated into every picked language.
abstract class Caption
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Caption._({
    this.id,
    required this.roomId,
    required this.seq,
    required this.at,
    required this.source,
    required this.sourceLang,
    required this.translations,
    required this.lost,
  });

  factory Caption({
    int? id,
    required int roomId,
    required int seq,
    required DateTime at,
    required String source,
    required String sourceLang,
    required Map<String, String> translations,
    required int lost,
  }) = _CaptionImpl;

  factory Caption.fromJson(Map<String, dynamic> jsonSerialization) {
    return Caption(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      seq: jsonSerialization['seq'] as int,
      at: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      source: jsonSerialization['source'] as String,
      sourceLang: jsonSerialization['sourceLang'] as String,
      translations: _it5oc8qd.Protocol().deserialize<Map<String, String>>(
        jsonSerialization['translations'],
      ),
      lost: jsonSerialization['lost'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  int seq;

  DateTime at;

  String source;

  String sourceLang;

  /// Language code -> translated line.
  Map<String, String> translations;

  int lost;

  /// Returns a shallow copy of this [Caption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Caption copyWith({
    int? id,
    int? roomId,
    int? seq,
    DateTime? at,
    String? source,
    String? sourceLang,
    Map<String, String>? translations,
    int? lost,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Caption',
      if (id != null) 'id': id,
      'roomId': roomId,
      'seq': seq,
      'at': at.toJson(),
      'source': source,
      'sourceLang': sourceLang,
      'translations': translations.toJson(),
      'lost': lost,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Caption',
      if (id != null) 'id': id,
      'roomId': roomId,
      'seq': seq,
      'at': at.toJson(),
      'source': source,
      'sourceLang': sourceLang,
      'translations': translations.toJson(),
      'lost': lost,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CaptionImpl extends Caption {
  _CaptionImpl({
    int? id,
    required int roomId,
    required int seq,
    required DateTime at,
    required String source,
    required String sourceLang,
    required Map<String, String> translations,
    required int lost,
  }) : super._(
         id: id,
         roomId: roomId,
         seq: seq,
         at: at,
         source: source,
         sourceLang: sourceLang,
         translations: translations,
         lost: lost,
       );

  /// Returns a shallow copy of this [Caption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Caption copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? seq,
    DateTime? at,
    String? source,
    String? sourceLang,
    Map<String, String>? translations,
    int? lost,
  }) {
    return Caption(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      seq: seq ?? this.seq,
      at: at ?? this.at,
      source: source ?? this.source,
      sourceLang: sourceLang ?? this.sourceLang,
      translations:
          translations ??
          this.translations.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      lost: lost ?? this.lost,
    );
  }
}
