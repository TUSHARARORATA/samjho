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

/// Everything a screen needs on first load. Never contains the teacher key.
abstract class RoomInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomInfo._({
    required this.code,
    required this.title,
    required this.status,
    required this.languages,
    required this.captions,
    required this.lostTotal,
  });

  factory RoomInfo({
    required String code,
    required String title,
    required String status,
    required List<String> languages,
    required List<_ire7zdt5.CaptionView> captions,
    required int lostTotal,
  }) = _RoomInfoImpl;

  factory RoomInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomInfo(
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      status: jsonSerialization['status'] as String,
      languages: _it5oc8qd.Protocol().deserialize<List<String>>(
        jsonSerialization['languages'],
      ),
      captions: _it5oc8qd.Protocol().deserialize<List<_ire7zdt5.CaptionView>>(
        jsonSerialization['captions'],
      ),
      lostTotal: jsonSerialization['lostTotal'] as int,
    );
  }

  String code;

  String title;

  String status;

  List<String> languages;

  List<_ire7zdt5.CaptionView> captions;

  int lostTotal;

  /// Returns a shallow copy of this [RoomInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomInfo copyWith({
    String? code,
    String? title,
    String? status,
    List<String>? languages,
    List<_ire7zdt5.CaptionView>? captions,
    int? lostTotal,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomInfo',
      'code': code,
      'title': title,
      'status': status,
      'languages': languages.toJson(),
      'captions': captions.toJson(valueToJson: (v) => v.toJson()),
      'lostTotal': lostTotal,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomInfo',
      'code': code,
      'title': title,
      'status': status,
      'languages': languages.toJson(),
      'captions': captions.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'lostTotal': lostTotal,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RoomInfoImpl extends RoomInfo {
  _RoomInfoImpl({
    required String code,
    required String title,
    required String status,
    required List<String> languages,
    required List<_ire7zdt5.CaptionView> captions,
    required int lostTotal,
  }) : super._(
         code: code,
         title: title,
         status: status,
         languages: languages,
         captions: captions,
         lostTotal: lostTotal,
       );

  /// Returns a shallow copy of this [RoomInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomInfo copyWith({
    String? code,
    String? title,
    String? status,
    List<String>? languages,
    List<_ire7zdt5.CaptionView>? captions,
    int? lostTotal,
  }) {
    return RoomInfo(
      code: code ?? this.code,
      title: title ?? this.title,
      status: status ?? this.status,
      languages: languages ?? this.languages.map((e0) => e0).toList(),
      captions: captions ?? this.captions.map((e0) => e0.copyWith()).toList(),
      lostTotal: lostTotal ?? this.lostTotal,
    );
  }
}
