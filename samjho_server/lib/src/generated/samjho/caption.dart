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
import 'dart:async' as _ida;
import 'package:samjho_server/src/generated/protocol.dart' as _iornt5pm;
import 'package:serverpod/serverpod.dart' as _is;

/// One spoken line, transcribed and translated into every picked language.
abstract class Caption
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      at: _is.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      source: jsonSerialization['source'] as String,
      sourceLang: jsonSerialization['sourceLang'] as String,
      translations: _iornt5pm.Protocol().deserialize<Map<String, String>>(
        jsonSerialization['translations'],
      ),
      lost: jsonSerialization['lost'] as int,
    );
  }

  static final t = CaptionTable();

  static const db = CaptionRepository._();

  @override
  int? id;

  int roomId;

  int seq;

  DateTime at;

  String source;

  String sourceLang;

  /// Language code -> translated line.
  Map<String, String> translations;

  int lost;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Caption]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static CaptionInclude include() {
    return CaptionInclude._();
  }

  static CaptionIncludeList includeList({
    _is.WhereExpressionBuilder<CaptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CaptionTable>? orderBy,
    _is.OrderByListBuilder<CaptionTable>? orderByList,
    CaptionInclude? include,
  }) {
    return CaptionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Caption.t),
      orderByList: orderByList?.call(Caption.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class CaptionUpdateTable extends _is.UpdateTable<CaptionTable> {
  CaptionUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<int, int> seq(int value) => _is.ColumnValue(
    table.seq,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> at(DateTime value) => _is.ColumnValue(
    table.at,
    value,
  );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<String, String> sourceLang(String value) => _is.ColumnValue(
    table.sourceLang,
    value,
  );

  _is.ColumnValue<Map<String, String>, Map<String, String>> translations(
    Map<String, String> value,
  ) => _is.ColumnValue(
    table.translations,
    value,
  );

  _is.ColumnValue<int, int> lost(int value) => _is.ColumnValue(
    table.lost,
    value,
  );
}

class CaptionTable extends _is.Table<int?> {
  CaptionTable({super.tableRelation}) : super(tableName: 'caption') {
    updateTable = CaptionUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    seq = _is.ColumnInt(
      'seq',
      this,
    );
    at = _is.ColumnDateTime(
      'at',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
    sourceLang = _is.ColumnString(
      'sourceLang',
      this,
    );
    translations = _is.ColumnSerializable<Map<String, String>>(
      'translations',
      this,
    );
    lost = _is.ColumnInt(
      'lost',
      this,
    );
  }

  late final CaptionUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnInt seq;

  late final _is.ColumnDateTime at;

  late final _is.ColumnString source;

  late final _is.ColumnString sourceLang;

  /// Language code -> translated line.
  late final _is.ColumnSerializable<Map<String, String>> translations;

  late final _is.ColumnInt lost;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    seq,
    at,
    source,
    sourceLang,
    translations,
    lost,
  ];
}

class CaptionInclude extends _is.IncludeObject {
  CaptionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Caption.t;
}

class CaptionIncludeList extends _is.IncludeList {
  CaptionIncludeList._({
    _is.WhereExpressionBuilder<CaptionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Caption.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Caption.t;
}

class CaptionRepository {
  const CaptionRepository._();

  /// Returns a list of [Caption]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Caption>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CaptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CaptionTable>? orderBy,
    _is.OrderByListBuilder<CaptionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Caption>(
      where: where?.call(Caption.t),
      orderBy: orderBy?.call(Caption.t),
      orderByList: orderByList?.call(Caption.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Caption]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Caption.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Caption>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CaptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CaptionTable>? orderBy,
    _is.OrderByListBuilder<CaptionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Caption>(
      where: where?.call(Caption.t),
      orderBy: orderBy?.call(Caption.t),
      orderByList: orderByList?.call(Caption.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Caption] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Caption?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CaptionTable>? where,
    int? offset,
    _is.OrderByBuilder<CaptionTable>? orderBy,
    _is.OrderByListBuilder<CaptionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Caption>(
      where: where?.call(Caption.t),
      orderBy: orderBy?.call(Caption.t),
      orderByList: orderByList?.call(Caption.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Caption] by its [id] or null if no such row exists.
  Future<Caption?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Caption>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Caption]s in the list and returns the inserted rows.
  ///
  /// The returned [Caption]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Caption>> insert(
    _is.DatabaseSession session,
    List<Caption> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Caption>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Caption] and returns the inserted row.
  ///
  /// The returned [Caption] will have its `id` field set.
  Future<Caption> insertRow(
    _is.DatabaseSession session,
    Caption row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Caption>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Caption]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Caption]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Caption>> upsert(
    _is.DatabaseSession session,
    List<Caption> rows, {
    required _is.ColumnSelections<CaptionTable> conflictColumns,
    _is.ColumnSelections<CaptionTable>? updateColumns,
    _is.WhereExpressionBuilder<CaptionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Caption>(
      rows,
      conflictColumns: conflictColumns(Caption.t),
      updateColumns: updateColumns?.call(Caption.t),
      updateWhere: updateWhere?.call(Caption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Caption] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Caption] will have its `id` field set.
  Future<Caption?> upsertRow(
    _is.DatabaseSession session,
    Caption row, {
    required _is.ColumnSelections<CaptionTable> conflictColumns,
    _is.ColumnSelections<CaptionTable>? updateColumns,
    _is.WhereExpressionBuilder<CaptionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Caption>(
      row,
      conflictColumns: conflictColumns(Caption.t),
      updateColumns: updateColumns?.call(Caption.t),
      updateWhere: updateWhere?.call(Caption.t),
      transaction: transaction,
    );
  }

  /// Updates all [Caption]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Caption>> update(
    _is.DatabaseSession session,
    List<Caption> rows, {
    _is.ColumnSelections<CaptionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Caption>(
      rows,
      columns: columns?.call(Caption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Caption]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Caption> updateRow(
    _is.DatabaseSession session,
    Caption row, {
    _is.ColumnSelections<CaptionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Caption>(
      row,
      columns: columns?.call(Caption.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Caption] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Caption?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CaptionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Caption>(
      id,
      columnValues: columnValues(Caption.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Caption]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Caption>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CaptionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CaptionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CaptionTable>? orderBy,
    _is.OrderByListBuilder<CaptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Caption>(
      columnValues: columnValues(Caption.t.updateTable),
      where: where(Caption.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Caption.t),
      orderByList: orderByList?.call(Caption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Caption]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Caption>> delete(
    _is.DatabaseSession session,
    List<Caption> rows, {
    _is.OrderByBuilder<CaptionTable>? orderBy,
    _is.OrderByListBuilder<CaptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Caption>(
      rows,
      orderBy: orderBy?.call(Caption.t),
      orderByList: orderByList?.call(Caption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Caption].
  Future<Caption> deleteRow(
    _is.DatabaseSession session,
    Caption row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Caption>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Caption>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CaptionTable> where,
    _is.OrderByBuilder<CaptionTable>? orderBy,
    _is.OrderByListBuilder<CaptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Caption>(
      where: where(Caption.t),
      orderBy: orderBy?.call(Caption.t),
      orderByList: orderByList?.call(Caption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CaptionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Caption>(
      where: where?.call(Caption.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Caption] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CaptionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Caption>(
      where: where(Caption.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
