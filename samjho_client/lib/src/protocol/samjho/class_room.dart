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

/// One live class. Students join by code and pick their language.
abstract class ClassRoom
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ClassRoom._({
    this.id,
    required this.code,
    required this.title,
    required this.teacherKey,
    required this.languages,
    required this.status,
    required this.createdAt,
    this.endedAt,
  });

  factory ClassRoom({
    int? id,
    required String code,
    required String title,
    required String teacherKey,
    required List<String> languages,
    required String status,
    required DateTime createdAt,
    DateTime? endedAt,
  }) = _ClassRoomImpl;

  factory ClassRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClassRoom(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      teacherKey: jsonSerialization['teacherKey'] as String,
      languages: _it5oc8qd.Protocol().deserialize<List<String>>(
        jsonSerialization['languages'],
      ),
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String title;

  /// Secret held only by the teacher's browser.
  String teacherKey;

  /// Language codes students have picked, e.g. [hi, ta, en].
  List<String> languages;

  /// live or ended
  String status;

  DateTime createdAt;

  DateTime? endedAt;

  /// Returns a shallow copy of this [ClassRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ClassRoom copyWith({
    int? id,
    String? code,
    String? title,
    String? teacherKey,
    List<String>? languages,
    String? status,
    DateTime? createdAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClassRoom',
      if (id != null) 'id': id,
      'code': code,
      'title': title,
      'teacherKey': teacherKey,
      'languages': languages.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClassRoom',
      if (id != null) 'id': id,
      'code': code,
      'title': title,
      'teacherKey': teacherKey,
      'languages': languages.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClassRoomImpl extends ClassRoom {
  _ClassRoomImpl({
    int? id,
    required String code,
    required String title,
    required String teacherKey,
    required List<String> languages,
    required String status,
    required DateTime createdAt,
    DateTime? endedAt,
  }) : super._(
         id: id,
         code: code,
         title: title,
         teacherKey: teacherKey,
         languages: languages,
         status: status,
         createdAt: createdAt,
         endedAt: endedAt,
       );

  /// Returns a shallow copy of this [ClassRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ClassRoom copyWith({
    Object? id = _Undefined,
    String? code,
    String? title,
    String? teacherKey,
    List<String>? languages,
    String? status,
    DateTime? createdAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  }) {
    return ClassRoom(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      title: title ?? this.title,
      teacherKey: teacherKey ?? this.teacherKey,
      languages: languages ?? this.languages.map((e0) => e0).toList(),
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}
