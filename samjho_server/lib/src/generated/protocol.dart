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
import 'package:samjho_server/src/generated/samjho/recap_point.dart'
    as _ixpoqttv;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ibt7oof6.Caption>,
          _is.getType<_itd17bef.CaptionView>,
          _is.getType<_if9cje5d.ClassCreated>,
          _is.getType<_iwe7m8gx.ClassRoom>,
          _is.getType<_i21yfbcb.LostTap>,
          _is.getType<_iy4tzpso.Recap>,
          _is.getType<_i583nj8m.RecapPoint>,
          _is.getType<_iewvici9.RoomInfo>,
          _is.getType<_i2fsi4vt.RoomUpdate>,
          _is.getType<_iyqydor8.SamjhoException>,
          _is.getType<_ibt7oof6.Caption?>,
          _is.getType<_itd17bef.CaptionView?>,
          _is.getType<_if9cje5d.ClassCreated?>,
          _is.getType<_iwe7m8gx.ClassRoom?>,
          _is.getType<_i21yfbcb.LostTap?>,
          _is.getType<_iy4tzpso.Recap?>,
          _is.getType<_i583nj8m.RecapPoint?>,
          _is.getType<_iewvici9.RoomInfo?>,
          _is.getType<_i2fsi4vt.RoomUpdate?>,
          _is.getType<_iyqydor8.SamjhoException?>,
          _is.getType<Map<String, String>>,
          _is.getType<List<String>>,
          _is.getType<List<_i583nj8m.RecapPoint>>,
          _is.getType<List<_itd17bef.CaptionView>>,
          _is.getType<List<String>?>,
          _is.getType<List<String>>,
          _is.getType<List<_ixpoqttv.RecapPoint>>,
          _is.getType<List<_ixpoqttv.RecapPoint>?>,
        ],
        modules: const [_isp.Protocol.new],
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'caption',
      dartName: 'Caption',
      schema: 'public',
      module: 'samjho',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'seq',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'at',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceLang',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'translations',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'Map<String,String>',
        ),
        _isp.ColumnDefinition(
          name: 'lost',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'caption_room_seq_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'seq',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'class_room',
      dartName: 'ClassRoom',
      schema: 'public',
      module: 'samjho',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'teacherKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'languages',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'class_room_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'lost_tap',
      dartName: 'LostTap',
      schema: 'public',
      module: 'samjho',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'seq',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'studentId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'at',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'lost_tap_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'recap',
      dartName: 'Recap',
      schema: 'public',
      module: 'samjho',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'lang',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'points',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:RecapPoint>',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'recap_room_lang_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'lang',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_ibt7oof6.Caption?>()) {
      return (data != null ? _ibt7oof6.Caption.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itd17bef.CaptionView?>()) {
      return (data != null ? _itd17bef.CaptionView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_if9cje5d.ClassCreated?>()) {
      return (data != null ? _if9cje5d.ClassCreated.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iwe7m8gx.ClassRoom?>()) {
      return (data != null ? _iwe7m8gx.ClassRoom.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i21yfbcb.LostTap?>()) {
      return (data != null ? _i21yfbcb.LostTap.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iy4tzpso.Recap?>()) {
      return (data != null ? _iy4tzpso.Recap.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i583nj8m.RecapPoint?>()) {
      return (data != null ? _i583nj8m.RecapPoint.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iewvici9.RoomInfo?>()) {
      return (data != null ? _iewvici9.RoomInfo.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2fsi4vt.RoomUpdate?>()) {
      return (data != null ? _i2fsi4vt.RoomUpdate.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iyqydor8.SamjhoException?>()) {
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
    if (t == _is.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ixpoqttv.RecapPoint>) {
      return (data as List)
              .map((e) => deserialize<_ixpoqttv.RecapPoint>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_ixpoqttv.RecapPoint>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ixpoqttv.RecapPoint>(e))
                    .toList()
              : null)
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ibt7oof6.Caption:
        return _ibt7oof6.Caption.t;
      case _iwe7m8gx.ClassRoom:
        return _iwe7m8gx.ClassRoom.t;
      case _i21yfbcb.LostTap:
        return _i21yfbcb.LostTap.t;
      case _iy4tzpso.Recap:
        return _iy4tzpso.Recap.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
