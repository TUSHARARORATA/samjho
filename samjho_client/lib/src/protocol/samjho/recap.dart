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
import '../samjho/recap_point.dart' as _i2qogqev;

/// End-of-class recap of the moments the room got lost, in one language.
abstract class Recap
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Recap._({
    this.id,
    required this.roomId,
    required this.lang,
    required this.points,
  });

  factory Recap({
    int? id,
    required int roomId,
    required String lang,
    required List<_i2qogqev.RecapPoint> points,
  }) = _RecapImpl;

  factory Recap.fromJson(Map<String, dynamic> jsonSerialization) {
    return Recap(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      lang: jsonSerialization['lang'] as String,
      points: _it5oc8qd.Protocol().deserialize<List<_i2qogqev.RecapPoint>>(
        jsonSerialization['points'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  String lang;

  List<_i2qogqev.RecapPoint> points;

  /// Returns a shallow copy of this [Recap]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Recap copyWith({
    int? id,
    int? roomId,
    String? lang,
    List<_i2qogqev.RecapPoint>? points,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Recap',
      if (id != null) 'id': id,
      'roomId': roomId,
      'lang': lang,
      'points': points.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Recap',
      if (id != null) 'id': id,
      'roomId': roomId,
      'lang': lang,
      'points': points.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecapImpl extends Recap {
  _RecapImpl({
    int? id,
    required int roomId,
    required String lang,
    required List<_i2qogqev.RecapPoint> points,
  }) : super._(
         id: id,
         roomId: roomId,
         lang: lang,
         points: points,
       );

  /// Returns a shallow copy of this [Recap]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Recap copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? lang,
    List<_i2qogqev.RecapPoint>? points,
  }) {
    return Recap(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      lang: lang ?? this.lang,
      points: points ?? this.points.map((e0) => e0.copyWith()).toList(),
    );
  }
}
