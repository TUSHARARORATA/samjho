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

abstract class ClassCreated
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ClassCreated._({
    required this.code,
    required this.teacherKey,
  });

  factory ClassCreated({
    required String code,
    required String teacherKey,
  }) = _ClassCreatedImpl;

  factory ClassCreated.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClassCreated(
      code: jsonSerialization['code'] as String,
      teacherKey: jsonSerialization['teacherKey'] as String,
    );
  }

  String code;

  String teacherKey;

  /// Returns a shallow copy of this [ClassCreated]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ClassCreated copyWith({
    String? code,
    String? teacherKey,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClassCreated',
      'code': code,
      'teacherKey': teacherKey,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClassCreated',
      'code': code,
      'teacherKey': teacherKey,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ClassCreatedImpl extends ClassCreated {
  _ClassCreatedImpl({
    required String code,
    required String teacherKey,
  }) : super._(
         code: code,
         teacherKey: teacherKey,
       );

  /// Returns a shallow copy of this [ClassCreated]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ClassCreated copyWith({
    String? code,
    String? teacherKey,
  }) {
    return ClassCreated(
      code: code ?? this.code,
      teacherKey: teacherKey ?? this.teacherKey,
    );
  }
}
