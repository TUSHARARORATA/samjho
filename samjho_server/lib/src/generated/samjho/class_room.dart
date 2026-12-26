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

/// One live class. Students join by code and pick their language.
abstract class ClassRoom
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      languages: _iornt5pm.Protocol().deserialize<List<String>>(
        jsonSerialization['languages'],
      ),
      status: jsonSerialization['status'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
    );
  }

  static final t = ClassRoomTable();

  static const db = ClassRoomRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ClassRoom]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ClassRoom copyWith({
    int? id,
    String? code,
    String? title,
    String? teacherKey,
    List<String>? languages,
    String? status,
    DateTime? createdAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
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

  static ClassRoomInclude include() {
    return ClassRoomInclude._();
  }

  static ClassRoomIncludeList includeList({
    _is.WhereExpressionBuilder<ClassRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClassRoomTable>? orderBy,
    _is.OrderByListBuilder<ClassRoomTable>? orderByList,
    ClassRoomInclude? include,
  }) {
    return ClassRoomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ClassRoom.t),
      orderByList: orderByList?.call(ClassRoom.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
  @override
  ClassRoom copyWith({
    Object? id = _Undefined,
    String? code,
    String? title,
    String? teacherKey,
    List<String>? languages,
    String? status,
    DateTime? createdAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
  }) {
    return ClassRoom(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      title: title ?? this.title,
      teacherKey: teacherKey ?? this.teacherKey,
      languages: languages ?? this.languages.map((e0) => e0).toList(),
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      endedAt: endedAt is _is.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}

class ClassRoomUpdateTable extends _is.UpdateTable<ClassRoomTable> {
  ClassRoomUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> teacherKey(String value) => _is.ColumnValue(
    table.teacherKey,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> languages(List<String> value) =>
      _is.ColumnValue(
        table.languages,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> endedAt(DateTime? value) =>
      _is.ColumnValue(
        table.endedAt,
        value,
      );
}

class ClassRoomTable extends _is.Table<int?> {
  ClassRoomTable({super.tableRelation}) : super(tableName: 'class_room') {
    updateTable = ClassRoomUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    teacherKey = _is.ColumnString(
      'teacherKey',
      this,
    );
    languages = _is.ColumnSerializable<List<String>>(
      'languages',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    endedAt = _is.ColumnDateTime(
      'endedAt',
      this,
    );
  }

  late final ClassRoomUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString title;

  /// Secret held only by the teacher's browser.
  late final _is.ColumnString teacherKey;

  /// Language codes students have picked, e.g. [hi, ta, en].
  late final _is.ColumnSerializable<List<String>> languages;

  /// live or ended
  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime endedAt;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    title,
    teacherKey,
    languages,
    status,
    createdAt,
    endedAt,
  ];
}

class ClassRoomInclude extends _is.IncludeObject {
  ClassRoomInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ClassRoom.t;
}

class ClassRoomIncludeList extends _is.IncludeList {
  ClassRoomIncludeList._({
    _is.WhereExpressionBuilder<ClassRoomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ClassRoom.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ClassRoom.t;
}

class ClassRoomRepository {
  const ClassRoomRepository._();

  /// Returns a list of [ClassRoom]s matching the given query parameters.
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
  Future<List<ClassRoom>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClassRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClassRoomTable>? orderBy,
    _is.OrderByListBuilder<ClassRoomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ClassRoom>(
      where: where?.call(ClassRoom.t),
      orderBy: orderBy?.call(ClassRoom.t),
      orderByList: orderByList?.call(ClassRoom.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ClassRoom]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ClassRoom.t`.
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
  _ida.Stream<List<ClassRoom>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClassRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClassRoomTable>? orderBy,
    _is.OrderByListBuilder<ClassRoomTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ClassRoom>(
      where: where?.call(ClassRoom.t),
      orderBy: orderBy?.call(ClassRoom.t),
      orderByList: orderByList?.call(ClassRoom.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ClassRoom] matching the given query parameters.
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
  Future<ClassRoom?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClassRoomTable>? where,
    int? offset,
    _is.OrderByBuilder<ClassRoomTable>? orderBy,
    _is.OrderByListBuilder<ClassRoomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ClassRoom>(
      where: where?.call(ClassRoom.t),
      orderBy: orderBy?.call(ClassRoom.t),
      orderByList: orderByList?.call(ClassRoom.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ClassRoom] by its [id] or null if no such row exists.
  Future<ClassRoom?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ClassRoom>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ClassRoom]s in the list and returns the inserted rows.
  ///
  /// The returned [ClassRoom]s will have their `id` fields set.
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
  Future<List<ClassRoom>> insert(
    _is.DatabaseSession session,
    List<ClassRoom> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ClassRoom>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ClassRoom] and returns the inserted row.
  ///
  /// The returned [ClassRoom] will have its `id` field set.
  Future<ClassRoom> insertRow(
    _is.DatabaseSession session,
    ClassRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ClassRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ClassRoom]s in the list and returns the resulting rows.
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
  /// The returned [ClassRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClassRoom>> upsert(
    _is.DatabaseSession session,
    List<ClassRoom> rows, {
    required _is.ColumnSelections<ClassRoomTable> conflictColumns,
    _is.ColumnSelections<ClassRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<ClassRoomTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ClassRoom>(
      rows,
      conflictColumns: conflictColumns(ClassRoom.t),
      updateColumns: updateColumns?.call(ClassRoom.t),
      updateWhere: updateWhere?.call(ClassRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ClassRoom] and returns the resulting row.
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
  /// The returned [ClassRoom] will have its `id` field set.
  Future<ClassRoom?> upsertRow(
    _is.DatabaseSession session,
    ClassRoom row, {
    required _is.ColumnSelections<ClassRoomTable> conflictColumns,
    _is.ColumnSelections<ClassRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<ClassRoomTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ClassRoom>(
      row,
      conflictColumns: conflictColumns(ClassRoom.t),
      updateColumns: updateColumns?.call(ClassRoom.t),
      updateWhere: updateWhere?.call(ClassRoom.t),
      transaction: transaction,
    );
  }

  /// Updates all [ClassRoom]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClassRoom>> update(
    _is.DatabaseSession session,
    List<ClassRoom> rows, {
    _is.ColumnSelections<ClassRoomTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ClassRoom>(
      rows,
      columns: columns?.call(ClassRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ClassRoom]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ClassRoom> updateRow(
    _is.DatabaseSession session,
    ClassRoom row, {
    _is.ColumnSelections<ClassRoomTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ClassRoom>(
      row,
      columns: columns?.call(ClassRoom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ClassRoom] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ClassRoom?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ClassRoomUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ClassRoom>(
      id,
      columnValues: columnValues(ClassRoom.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ClassRoom]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClassRoom>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ClassRoomUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ClassRoomTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClassRoomTable>? orderBy,
    _is.OrderByListBuilder<ClassRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ClassRoom>(
      columnValues: columnValues(ClassRoom.t.updateTable),
      where: where(ClassRoom.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ClassRoom.t),
      orderByList: orderByList?.call(ClassRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ClassRoom]s in the list and returns the deleted rows.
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
  Future<List<ClassRoom>> delete(
    _is.DatabaseSession session,
    List<ClassRoom> rows, {
    _is.OrderByBuilder<ClassRoomTable>? orderBy,
    _is.OrderByListBuilder<ClassRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ClassRoom>(
      rows,
      orderBy: orderBy?.call(ClassRoom.t),
      orderByList: orderByList?.call(ClassRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ClassRoom].
  Future<ClassRoom> deleteRow(
    _is.DatabaseSession session,
    ClassRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ClassRoom>(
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
  Future<List<ClassRoom>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClassRoomTable> where,
    _is.OrderByBuilder<ClassRoomTable>? orderBy,
    _is.OrderByListBuilder<ClassRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ClassRoom>(
      where: where(ClassRoom.t),
      orderBy: orderBy?.call(ClassRoom.t),
      orderByList: orderByList?.call(ClassRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClassRoomTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ClassRoom>(
      where: where?.call(ClassRoom.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ClassRoom] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClassRoomTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ClassRoom>(
      where: where(ClassRoom.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
