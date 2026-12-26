/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:samjho_client/src/protocol/samjho/recap_point.dart'
    as _i0fry5l7;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'samjho/caption.dart' as _ibt7oof6;
import 'samjho/caption_view.dart' as _itd17bef;
import 'samjho/class_created.dart' as _if9cje5d;
import 'samjho/class_room.dart' as _iwe7m8gx;
import 'samjho/lost_tap.dart' as _i21yfbcb;
import 'samjho/recap.dart' as _iy4tzpso;
import 'samjho/recap_point.dart' as _i583nj8m;
import 'samjho/room_info.dart' as _iewvici9;
import 'samjho/room_update.dart' as _i2fsi4vt;
import 'samjho/samjho_exception.dart' as _iyqydor8;
export 'samjho/caption.dart';
export 'samjho/caption_view.dart';
export 'samjho/class_created.dart';
export 'samjho/class_room.dart';
export 'samjho/lost_tap.dart';
export 'samjho/recap.dart';
export 'samjho/recap_point.dart';
export 'samjho/room_info.dart';
export 'samjho/room_update.dart';
export 'samjho/samjho_exception.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ibt7oof6.Caption>,
          _isc.getType<_itd17bef.CaptionView>,
          _isc.getType<_if9cje5d.ClassCreated>,
          _isc.getType<_iwe7m8gx.ClassRoom>,
          _isc.getType<_i21yfbcb.LostTap>,
          _isc.getType<_iy4tzpso.Recap>,
          _isc.getType<_i583nj8m.RecapPoint>,
          _isc.getType<_iewvici9.RoomInfo>,
          _isc.getType<_i2fsi4vt.RoomUpdate>,
          _isc.getType<_iyqydor8.SamjhoException>,
          _isc.getType<_ibt7oof6.Caption?>,
          _isc.getType<_itd17bef.CaptionView?>,
          _isc.getType<_if9cje5d.ClassCreated?>,
          _isc.getType<_iwe7m8gx.ClassRoom?>,
          _isc.getType<_i21yfbcb.LostTap?>,
          _isc.getType<_iy4tzpso.Recap?>,
          _isc.getType<_i583nj8m.RecapPoint?>,
          _isc.getType<_iewvici9.RoomInfo?>,
          _isc.getType<_i2fsi4vt.RoomUpdate?>,
          _isc.getType<_iyqydor8.SamjhoException?>,
          _isc.getType<Map<String, String>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_i583nj8m.RecapPoint>>,
          _isc.getType<List<_itd17bef.CaptionView>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_i0fry5l7.RecapPoint>>,
          _isc.getType<List<_i0fry5l7.RecapPoint>?>,
        ],
        modules: const [],
        classNames: const [
          'Caption',
          'CaptionView',
          'ClassCreated',
          'ClassRoom',
          'LostTap',
          'Recap',
          'RecapPoint',
          'RoomInfo',
          'RoomUpdate',
          'SamjhoException',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ibt7oof6.Caption) {
      return _ibt7oof6.Caption.fromJson(data) as T;
    }
    if (t == _itd17bef.CaptionView) {
      return _itd17bef.CaptionView.fromJson(data) as T;
    }
    if (t == _if9cje5d.ClassCreated) {
      return _if9cje5d.ClassCreated.fromJson(data) as T;
    }
    if (t == _iwe7m8gx.ClassRoom) {
      return _iwe7m8gx.ClassRoom.fromJson(data) as T;
    }
    if (t == _i21yfbcb.LostTap) {
      return _i21yfbcb.LostTap.fromJson(data) as T;
    }
    if (t == _iy4tzpso.Recap) {
      return _iy4tzpso.Recap.fromJson(data) as T;
    }
    if (t == _i583nj8m.RecapPoint) {
      return _i583nj8m.RecapPoint.fromJson(data) as T;
    }
    if (t == _iewvici9.RoomInfo) {
      return _iewvici9.RoomInfo.fromJson(data) as T;
    }
    if (t == _i2fsi4vt.RoomUpdate) {
      return _i2fsi4vt.RoomUpdate.fromJson(data) as T;
    }
    if (t == _iyqydor8.SamjhoException) {
      return _iyqydor8.SamjhoException.fromJson(data) as T;
    }
    if (t == _isc.getType<_ibt7oof6.Caption?>()) {
      return (data != null ? _ibt7oof6.Caption.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itd17bef.CaptionView?>()) {
      return (data != null ? _itd17bef.CaptionView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_if9cje5d.ClassCreated?>()) {
      return (data != null ? _if9cje5d.ClassCreated.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iwe7m8gx.ClassRoom?>()) {
      return (data != null ? _iwe7m8gx.ClassRoom.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i21yfbcb.LostTap?>()) {
      return (data != null ? _i21yfbcb.LostTap.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iy4tzpso.Recap?>()) {
      return (data != null ? _iy4tzpso.Recap.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i583nj8m.RecapPoint?>()) {
      return (data != null ? _i583nj8m.RecapPoint.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iewvici9.RoomInfo?>()) {
      return (data != null ? _iewvici9.RoomInfo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2fsi4vt.RoomUpdate?>()) {
      return (data != null ? _i2fsi4vt.RoomUpdate.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iyqydor8.SamjhoException?>()) {
      return (data != null ? _iyqydor8.SamjhoException.fromJson(data) : null)
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i583nj8m.RecapPoint>) {
      return (data as List)
              .map((e) => deserialize<_i583nj8m.RecapPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_itd17bef.CaptionView>) {
      return (data as List)
              .map((e) => deserialize<_itd17bef.CaptionView>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i0fry5l7.RecapPoint>) {
      return (data as List)
              .map((e) => deserialize<_i0fry5l7.RecapPoint>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_i0fry5l7.RecapPoint>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i0fry5l7.RecapPoint>(e))
                    .toList()
              : null)
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ibt7oof6.Caption => 'Caption',
      _itd17bef.CaptionView => 'CaptionView',
      _if9cje5d.ClassCreated => 'ClassCreated',
      _iwe7m8gx.ClassRoom => 'ClassRoom',
      _i21yfbcb.LostTap => 'LostTap',
      _iy4tzpso.Recap => 'Recap',
      _i583nj8m.RecapPoint => 'RecapPoint',
      _iewvici9.RoomInfo => 'RoomInfo',
      _i2fsi4vt.RoomUpdate => 'RoomUpdate',
      _iyqydor8.SamjhoException => 'SamjhoException',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('samjho.', '');
    }

    switch (data) {
      case _ibt7oof6.Caption():
        return 'Caption';
      case _itd17bef.CaptionView():
        return 'CaptionView';
      case _if9cje5d.ClassCreated():
        return 'ClassCreated';
      case _iwe7m8gx.ClassRoom():
        return 'ClassRoom';
      case _i21yfbcb.LostTap():
        return 'LostTap';
      case _iy4tzpso.Recap():
        return 'Recap';
      case _i583nj8m.RecapPoint():
        return 'RecapPoint';
      case _iewvici9.RoomInfo():
        return 'RoomInfo';
      case _i2fsi4vt.RoomUpdate():
        return 'RoomUpdate';
      case _iyqydor8.SamjhoException():
        return 'SamjhoException';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Caption') {
      return deserialize<_ibt7oof6.Caption>(data['data']);
    }
    if (dataClassName == 'CaptionView') {
      return deserialize<_itd17bef.CaptionView>(data['data']);
    }
    if (dataClassName == 'ClassCreated') {
      return deserialize<_if9cje5d.ClassCreated>(data['data']);
    }
    if (dataClassName == 'ClassRoom') {
      return deserialize<_iwe7m8gx.ClassRoom>(data['data']);
    }
    if (dataClassName == 'LostTap') {
      return deserialize<_i21yfbcb.LostTap>(data['data']);
    }
    if (dataClassName == 'Recap') {
      return deserialize<_iy4tzpso.Recap>(data['data']);
    }
    if (dataClassName == 'RecapPoint') {
      return deserialize<_i583nj8m.RecapPoint>(data['data']);
    }
    if (dataClassName == 'RoomInfo') {
      return deserialize<_iewvici9.RoomInfo>(data['data']);
    }
    if (dataClassName == 'RoomUpdate') {
      return deserialize<_i2fsi4vt.RoomUpdate>(data['data']);
    }
    if (dataClassName == 'SamjhoException') {
      return deserialize<_iyqydor8.SamjhoException>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'samjho';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
