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
import 'package:samjho_server/src/generated/protocol.dart' as _iornt5pm;
import 'package:serverpod/serverpod.dart' as _is;

/// A caption as sent to screens.
abstract class CaptionView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  CaptionView._({
    required this.seq,
    required this.at,
    required this.source,
    required this.sourceLang,
    required this.translations,
    required this.lost,
  });

  factory CaptionView({
    required int seq,
    required DateTime at,
    required String source,
    required String sourceLang,
    required Map<String, String> translations,
    required int lost,
  }) = _CaptionViewImpl;

  factory CaptionView.fromJson(Map<String, dynamic> jsonSerialization) {
    return CaptionView(
      seq: jsonSerialization['seq'] as int,
      at: _is.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      source: jsonSerialization['source'] as String,
      sourceLang: jsonSerialization['sourceLang'] as String,
      translations: _iornt5pm.Protocol().deserialize<Map<String, String>>(
        jsonSerialization['translations'],
      ),
      lost: jsonSerialization['lost'] as int,
    );
  }

  int seq;

  DateTime at;

  String source;

  String sourceLang;

  Map<String, String> translations;

  int lost;

  /// Returns a shallow copy of this [CaptionView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CaptionView copyWith({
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
      '__className__': 'CaptionView',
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
      '__className__': 'CaptionView',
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
    return _is.SerializationManager.encode(this);
  }
}

class _CaptionViewImpl extends CaptionView {
  _CaptionViewImpl({
    required int seq,
    required DateTime at,
    required String source,
    required String sourceLang,
    required Map<String, String> translations,
    required int lost,
  }) : super._(
         seq: seq,
         at: at,
         source: source,
         sourceLang: sourceLang,
         translations: translations,
         lost: lost,
       );

  /// Returns a shallow copy of this [CaptionView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CaptionView copyWith({
    int? seq,
    DateTime? at,
    String? source,
    String? sourceLang,
    Map<String, String>? translations,
    int? lost,
  }) {
    return CaptionView(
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
