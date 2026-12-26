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
import '../samjho/recap_point.dart' as _i2qogqev;

/// End-of-class recap of the moments the room got lost, in one language.
abstract class Recap implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      points: _iornt5pm.Protocol().deserialize<List<_i2qogqev.RecapPoint>>(
        jsonSerialization['points'],
      ),
    );
  }

  static final t = RecapTable();

  static const db = RecapRepository._();

  @override
  int? id;

  int roomId;

  String lang;

  List<_i2qogqev.RecapPoint> points;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Recap]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static RecapInclude include() {
    return RecapInclude._();
  }

  static RecapIncludeList includeList({
    _is.WhereExpressionBuilder<RecapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecapTable>? orderBy,
    _is.OrderByListBuilder<RecapTable>? orderByList,
    RecapInclude? include,
  }) {
    return RecapIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Recap.t),
      orderByList: orderByList?.call(Recap.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class RecapUpdateTable extends _is.UpdateTable<RecapTable> {
  RecapUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<String, String> lang(String value) => _is.ColumnValue(
    table.lang,
    value,
  );

  _is.ColumnValue<List<_i2qogqev.RecapPoint>, List<_i2qogqev.RecapPoint>>
  points(List<_i2qogqev.RecapPoint> value) => _is.ColumnValue(
    table.points,
    value,
  );
}

class RecapTable extends _is.Table<int?> {
  RecapTable({super.tableRelation}) : super(tableName: 'recap') {
    updateTable = RecapUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    lang = _is.ColumnString(
      'lang',
      this,
    );
    points = _is.ColumnSerializable<List<_i2qogqev.RecapPoint>>(
      'points',
      this,
    );
  }

  late final RecapUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnString lang;

  late final _is.ColumnSerializable<List<_i2qogqev.RecapPoint>> points;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    lang,
    points,
  ];
}

class RecapInclude extends _is.IncludeObject {
  RecapInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Recap.t;
}

class RecapIncludeList extends _is.IncludeList {
  RecapIncludeList._({
    _is.WhereExpressionBuilder<RecapTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Recap.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Recap.t;
}

class RecapRepository {
  const RecapRepository._();

  /// Returns a list of [Recap]s matching the given query parameters.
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
  Future<List<Recap>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecapTable>? orderBy,
    _is.OrderByListBuilder<RecapTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Recap>(
      where: where?.call(Recap.t),
      orderBy: orderBy?.call(Recap.t),
      orderByList: orderByList?.call(Recap.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Recap]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Recap.t`.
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
  _ida.Stream<List<Recap>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecapTable>? orderBy,
    _is.OrderByListBuilder<RecapTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Recap>(
      where: where?.call(Recap.t),
      orderBy: orderBy?.call(Recap.t),
      orderByList: orderByList?.call(Recap.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Recap] matching the given query parameters.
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
  Future<Recap?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecapTable>? where,
    int? offset,
    _is.OrderByBuilder<RecapTable>? orderBy,
    _is.OrderByListBuilder<RecapTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Recap>(
      where: where?.call(Recap.t),
      orderBy: orderBy?.call(Recap.t),
      orderByList: orderByList?.call(Recap.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Recap] by its [id] or null if no such row exists.
  Future<Recap?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Recap>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Recap]s in the list and returns the inserted rows.
  ///
  /// The returned [Recap]s will have their `id` fields set.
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
  Future<List<Recap>> insert(
    _is.DatabaseSession session,
    List<Recap> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Recap>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Recap] and returns the inserted row.
  ///
  /// The returned [Recap] will have its `id` field set.
  Future<Recap> insertRow(
    _is.DatabaseSession session,
    Recap row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Recap>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Recap]s in the list and returns the resulting rows.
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
  /// The returned [Recap]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Recap>> upsert(
    _is.DatabaseSession session,
    List<Recap> rows, {
    required _is.ColumnSelections<RecapTable> conflictColumns,
    _is.ColumnSelections<RecapTable>? updateColumns,
    _is.WhereExpressionBuilder<RecapTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Recap>(
      rows,
      conflictColumns: conflictColumns(Recap.t),
      updateColumns: updateColumns?.call(Recap.t),
      updateWhere: updateWhere?.call(Recap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Recap] and returns the resulting row.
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
  /// The returned [Recap] will have its `id` field set.
  Future<Recap?> upsertRow(
    _is.DatabaseSession session,
    Recap row, {
    required _is.ColumnSelections<RecapTable> conflictColumns,
    _is.ColumnSelections<RecapTable>? updateColumns,
    _is.WhereExpressionBuilder<RecapTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Recap>(
      row,
      conflictColumns: conflictColumns(Recap.t),
      updateColumns: updateColumns?.call(Recap.t),
      updateWhere: updateWhere?.call(Recap.t),
      transaction: transaction,
    );
  }

  /// Updates all [Recap]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Recap>> update(
    _is.DatabaseSession session,
    List<Recap> rows, {
    _is.ColumnSelections<RecapTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Recap>(
      rows,
      columns: columns?.call(Recap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Recap]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Recap> updateRow(
    _is.DatabaseSession session,
    Recap row, {
    _is.ColumnSelections<RecapTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Recap>(
      row,
      columns: columns?.call(Recap.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Recap] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Recap?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RecapUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Recap>(
      id,
      columnValues: columnValues(Recap.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Recap]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Recap>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RecapUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RecapTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecapTable>? orderBy,
    _is.OrderByListBuilder<RecapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Recap>(
      columnValues: columnValues(Recap.t.updateTable),
      where: where(Recap.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Recap.t),
      orderByList: orderByList?.call(Recap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Recap]s in the list and returns the deleted rows.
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
  Future<List<Recap>> delete(
    _is.DatabaseSession session,
    List<Recap> rows, {
    _is.OrderByBuilder<RecapTable>? orderBy,
    _is.OrderByListBuilder<RecapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Recap>(
      rows,
      orderBy: orderBy?.call(Recap.t),
      orderByList: orderByList?.call(Recap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Recap].
  Future<Recap> deleteRow(
    _is.DatabaseSession session,
    Recap row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Recap>(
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
  Future<List<Recap>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecapTable> where,
    _is.OrderByBuilder<RecapTable>? orderBy,
    _is.OrderByListBuilder<RecapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Recap>(
      where: where(Recap.t),
      orderBy: orderBy?.call(Recap.t),
      orderByList: orderByList?.call(Recap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecapTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Recap>(
      where: where?.call(Recap.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Recap] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecapTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Recap>(
      where: where(Recap.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
