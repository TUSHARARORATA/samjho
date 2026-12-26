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

abstract class RecapPoint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecapPoint._({
    required this.seq,
    required this.lost,
    required this.said,
    required this.explain,
  });

  factory RecapPoint({
    required int seq,
    required int lost,
    required String said,
    required String explain,
  }) = _RecapPointImpl;

  factory RecapPoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecapPoint(
      seq: jsonSerialization['seq'] as int,
      lost: jsonSerialization['lost'] as int,
      said: jsonSerialization['said'] as String,
      explain: jsonSerialization['explain'] as String,
    );
  }

  int seq;

  int lost;

  /// What the teacher said at that moment (in this language).
  String said;

  /// A simpler re-explanation.
  String explain;

  /// Returns a shallow copy of this [RecapPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecapPoint copyWith({
    int? seq,
    int? lost,
    String? said,
    String? explain,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecapPoint',
      'seq': seq,
      'lost': lost,
      'said': said,
      'explain': explain,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecapPoint',
      'seq': seq,
      'lost': lost,
      'said': said,
      'explain': explain,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RecapPointImpl extends RecapPoint {
  _RecapPointImpl({
    required int seq,
    required int lost,
    required String said,
    required String explain,
  }) : super._(
         seq: seq,
         lost: lost,
         said: said,
         explain: explain,
       );

  /// Returns a shallow copy of this [RecapPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecapPoint copyWith({
    int? seq,
    int? lost,
    String? said,
    String? explain,
  }) {
    return RecapPoint(
      seq: seq ?? this.seq,
      lost: lost ?? this.lost,
      said: said ?? this.said,
      explain: explain ?? this.explain,
    );
  }
}
