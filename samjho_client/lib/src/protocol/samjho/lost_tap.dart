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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// An anonymous "I'm lost" tap, attached to the line being spoken at that moment.
abstract class LostTap
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LostTap._({
    this.id,
    required this.roomId,
    required this.seq,
    required this.studentId,
    required this.at,
  });

  factory LostTap({
    int? id,
    required int roomId,
    required int seq,
    required String studentId,
    required DateTime at,
  }) = _LostTapImpl;

  factory LostTap.fromJson(Map<String, dynamic> jsonSerialization) {
    return LostTap(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      seq: jsonSerialization['seq'] as int,
      studentId: jsonSerialization['studentId'] as String,
      at: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  int seq;

  String studentId;

  DateTime at;

  /// Returns a shallow copy of this [LostTap]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LostTap copyWith({
    int? id,
    int? roomId,
    int? seq,
    String? studentId,
    DateTime? at,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LostTap',
      if (id != null) 'id': id,
      'roomId': roomId,
      'seq': seq,
      'studentId': studentId,
      'at': at.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LostTap',
      if (id != null) 'id': id,
      'roomId': roomId,
      'seq': seq,
      'studentId': studentId,
      'at': at.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LostTapImpl extends LostTap {
  _LostTapImpl({
    int? id,
    required int roomId,
    required int seq,
    required String studentId,
    required DateTime at,
  }) : super._(
         id: id,
         roomId: roomId,
         seq: seq,
         studentId: studentId,
         at: at,
       );

  /// Returns a shallow copy of this [LostTap]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LostTap copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? seq,
    String? studentId,
    DateTime? at,
  }) {
    return LostTap(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      seq: seq ?? this.seq,
      studentId: studentId ?? this.studentId,
      at: at ?? this.at,
    );
  }
}
