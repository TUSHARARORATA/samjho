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
import 'package:serverpod/serverpod.dart' as _is;

/// An anonymous "I'm lost" tap, attached to the line being spoken at that moment.
abstract class LostTap
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      at: _is.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
    );
  }

  static final t = LostTapTable();

  static const db = LostTapRepository._();

  @override
  int? id;

  int roomId;

  int seq;

  String studentId;

  DateTime at;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LostTap]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static LostTapInclude include() {
    return LostTapInclude._();
  }

  static LostTapIncludeList includeList({
    _is.WhereExpressionBuilder<LostTapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LostTapTable>? orderBy,
    _is.OrderByListBuilder<LostTapTable>? orderByList,
    LostTapInclude? include,
  }) {
    return LostTapIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LostTap.t),
      orderByList: orderByList?.call(LostTap.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class LostTapUpdateTable extends _is.UpdateTable<LostTapTable> {
  LostTapUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<int, int> seq(int value) => _is.ColumnValue(
    table.seq,
    value,
  );

  _is.ColumnValue<String, String> studentId(String value) => _is.ColumnValue(
    table.studentId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> at(DateTime value) => _is.ColumnValue(
    table.at,
    value,
  );
}

class LostTapTable extends _is.Table<int?> {
  LostTapTable({super.tableRelation}) : super(tableName: 'lost_tap') {
    updateTable = LostTapUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    seq = _is.ColumnInt(
      'seq',
      this,
    );
    studentId = _is.ColumnString(
      'studentId',
      this,
    );
    at = _is.ColumnDateTime(
      'at',
      this,
    );
  }

  late final LostTapUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnInt seq;

  late final _is.ColumnString studentId;

  late final _is.ColumnDateTime at;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    seq,
    studentId,
    at,
  ];
}

class LostTapInclude extends _is.IncludeObject {
  LostTapInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LostTap.t;
}

class LostTapIncludeList extends _is.IncludeList {
  LostTapIncludeList._({
    _is.WhereExpressionBuilder<LostTapTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LostTap.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LostTap.t;
}

class LostTapRepository {
  const LostTapRepository._();

  /// Returns a list of [LostTap]s matching the given query parameters.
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
  Future<List<LostTap>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LostTapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LostTapTable>? orderBy,
    _is.OrderByListBuilder<LostTapTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LostTap>(
      where: where?.call(LostTap.t),
      orderBy: orderBy?.call(LostTap.t),
      orderByList: orderByList?.call(LostTap.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LostTap]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LostTap.t`.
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
  _ida.Stream<List<LostTap>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LostTapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LostTapTable>? orderBy,
    _is.OrderByListBuilder<LostTapTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LostTap>(
      where: where?.call(LostTap.t),
      orderBy: orderBy?.call(LostTap.t),
      orderByList: orderByList?.call(LostTap.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LostTap] matching the given query parameters.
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
  Future<LostTap?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LostTapTable>? where,
    int? offset,
    _is.OrderByBuilder<LostTapTable>? orderBy,
    _is.OrderByListBuilder<LostTapTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LostTap>(
      where: where?.call(LostTap.t),
      orderBy: orderBy?.call(LostTap.t),
      orderByList: orderByList?.call(LostTap.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LostTap] by its [id] or null if no such row exists.
  Future<LostTap?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LostTap>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LostTap]s in the list and returns the inserted rows.
  ///
  /// The returned [LostTap]s will have their `id` fields set.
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
  Future<List<LostTap>> insert(
    _is.DatabaseSession session,
    List<LostTap> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LostTap>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LostTap] and returns the inserted row.
  ///
  /// The returned [LostTap] will have its `id` field set.
  Future<LostTap> insertRow(
    _is.DatabaseSession session,
    LostTap row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LostTap>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LostTap]s in the list and returns the resulting rows.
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
  /// The returned [LostTap]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LostTap>> upsert(
    _is.DatabaseSession session,
    List<LostTap> rows, {
    required _is.ColumnSelections<LostTapTable> conflictColumns,
    _is.ColumnSelections<LostTapTable>? updateColumns,
    _is.WhereExpressionBuilder<LostTapTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LostTap>(
      rows,
      conflictColumns: conflictColumns(LostTap.t),
      updateColumns: updateColumns?.call(LostTap.t),
      updateWhere: updateWhere?.call(LostTap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LostTap] and returns the resulting row.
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
  /// The returned [LostTap] will have its `id` field set.
  Future<LostTap?> upsertRow(
    _is.DatabaseSession session,
    LostTap row, {
    required _is.ColumnSelections<LostTapTable> conflictColumns,
    _is.ColumnSelections<LostTapTable>? updateColumns,
    _is.WhereExpressionBuilder<LostTapTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LostTap>(
      row,
      conflictColumns: conflictColumns(LostTap.t),
      updateColumns: updateColumns?.call(LostTap.t),
      updateWhere: updateWhere?.call(LostTap.t),
      transaction: transaction,
    );
  }

  /// Updates all [LostTap]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LostTap>> update(
    _is.DatabaseSession session,
    List<LostTap> rows, {
    _is.ColumnSelections<LostTapTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LostTap>(
      rows,
      columns: columns?.call(LostTap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LostTap]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LostTap> updateRow(
    _is.DatabaseSession session,
    LostTap row, {
    _is.ColumnSelections<LostTapTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LostTap>(
      row,
      columns: columns?.call(LostTap.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LostTap] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LostTap?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LostTapUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LostTap>(
      id,
      columnValues: columnValues(LostTap.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LostTap]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LostTap>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LostTapUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<LostTapTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LostTapTable>? orderBy,
    _is.OrderByListBuilder<LostTapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LostTap>(
      columnValues: columnValues(LostTap.t.updateTable),
      where: where(LostTap.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LostTap.t),
      orderByList: orderByList?.call(LostTap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LostTap]s in the list and returns the deleted rows.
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
  Future<List<LostTap>> delete(
    _is.DatabaseSession session,
    List<LostTap> rows, {
    _is.OrderByBuilder<LostTapTable>? orderBy,
    _is.OrderByListBuilder<LostTapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LostTap>(
      rows,
      orderBy: orderBy?.call(LostTap.t),
      orderByList: orderByList?.call(LostTap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LostTap].
  Future<LostTap> deleteRow(
    _is.DatabaseSession session,
    LostTap row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LostTap>(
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
  Future<List<LostTap>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LostTapTable> where,
    _is.OrderByBuilder<LostTapTable>? orderBy,
    _is.OrderByListBuilder<LostTapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LostTap>(
      where: where(LostTap.t),
      orderBy: orderBy?.call(LostTap.t),
      orderByList: orderByList?.call(LostTap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LostTapTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LostTap>(
      where: where?.call(LostTap.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LostTap] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LostTapTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LostTap>(
      where: where(LostTap.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
