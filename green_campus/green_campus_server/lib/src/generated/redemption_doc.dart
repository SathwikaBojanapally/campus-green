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

abstract class RedemptionDoc
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RedemptionDoc._({
    this.id,
    required this.userId,
    required this.userName,
    required this.perkId,
    required this.perkName,
    required this.pointsCost,
    required this.code,
    required this.status,
    required this.hidden,
    required this.createdAt,
  });

  factory RedemptionDoc({
    int? id,
    required String userId,
    required String userName,
    required String perkId,
    required String perkName,
    required int pointsCost,
    required String code,
    required String status,
    required bool hidden,
    required DateTime createdAt,
  }) = _RedemptionDocImpl;

  factory RedemptionDoc.fromJson(Map<String, dynamic> jsonSerialization) {
    return RedemptionDoc(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      userName: jsonSerialization['userName'] as String,
      perkId: jsonSerialization['perkId'] as String,
      perkName: jsonSerialization['perkName'] as String,
      pointsCost: jsonSerialization['pointsCost'] as int,
      code: jsonSerialization['code'] as String,
      status: jsonSerialization['status'] as String,
      hidden: _is.BoolJsonExtension.fromJson(jsonSerialization['hidden']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RedemptionDocTable();

  static const db = RedemptionDocRepository._();

  @override
  int? id;

  String userId;

  String userName;

  String perkId;

  String perkName;

  int pointsCost;

  String code;

  String status;

  bool hidden;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RedemptionDoc]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RedemptionDoc copyWith({
    int? id,
    String? userId,
    String? userName,
    String? perkId,
    String? perkName,
    int? pointsCost,
    String? code,
    String? status,
    bool? hidden,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RedemptionDoc',
      if (id != null) 'id': id,
      'userId': userId,
      'userName': userName,
      'perkId': perkId,
      'perkName': perkName,
      'pointsCost': pointsCost,
      'code': code,
      'status': status,
      'hidden': hidden,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RedemptionDoc',
      if (id != null) 'id': id,
      'userId': userId,
      'userName': userName,
      'perkId': perkId,
      'perkName': perkName,
      'pointsCost': pointsCost,
      'code': code,
      'status': status,
      'hidden': hidden,
      'createdAt': createdAt.toJson(),
    };
  }

  static RedemptionDocInclude include() {
    return RedemptionDocInclude._();
  }

  static RedemptionDocIncludeList includeList({
    _is.WhereExpressionBuilder<RedemptionDocTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RedemptionDocTable>? orderBy,
    _is.OrderByListBuilder<RedemptionDocTable>? orderByList,
    RedemptionDocInclude? include,
  }) {
    return RedemptionDocIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RedemptionDoc.t),
      orderByList: orderByList?.call(RedemptionDoc.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RedemptionDocImpl extends RedemptionDoc {
  _RedemptionDocImpl({
    int? id,
    required String userId,
    required String userName,
    required String perkId,
    required String perkName,
    required int pointsCost,
    required String code,
    required String status,
    required bool hidden,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         userName: userName,
         perkId: perkId,
         perkName: perkName,
         pointsCost: pointsCost,
         code: code,
         status: status,
         hidden: hidden,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RedemptionDoc]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RedemptionDoc copyWith({
    Object? id = _Undefined,
    String? userId,
    String? userName,
    String? perkId,
    String? perkName,
    int? pointsCost,
    String? code,
    String? status,
    bool? hidden,
    DateTime? createdAt,
  }) {
    return RedemptionDoc(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      perkId: perkId ?? this.perkId,
      perkName: perkName ?? this.perkName,
      pointsCost: pointsCost ?? this.pointsCost,
      code: code ?? this.code,
      status: status ?? this.status,
      hidden: hidden ?? this.hidden,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RedemptionDocUpdateTable extends _is.UpdateTable<RedemptionDocTable> {
  RedemptionDocUpdateTable(super.table);

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> userName(String value) => _is.ColumnValue(
    table.userName,
    value,
  );

  _is.ColumnValue<String, String> perkId(String value) => _is.ColumnValue(
    table.perkId,
    value,
  );

  _is.ColumnValue<String, String> perkName(String value) => _is.ColumnValue(
    table.perkName,
    value,
  );

  _is.ColumnValue<int, int> pointsCost(int value) => _is.ColumnValue(
    table.pointsCost,
    value,
  );

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<bool, bool> hidden(bool value) => _is.ColumnValue(
    table.hidden,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RedemptionDocTable extends _is.Table<int?> {
  RedemptionDocTable({super.tableRelation})
    : super(tableName: 'redemption_doc') {
    updateTable = RedemptionDocUpdateTable(this);
    userId = _is.ColumnString(
      'userId',
      this,
    );
    userName = _is.ColumnString(
      'userName',
      this,
    );
    perkId = _is.ColumnString(
      'perkId',
      this,
    );
    perkName = _is.ColumnString(
      'perkName',
      this,
    );
    pointsCost = _is.ColumnInt(
      'pointsCost',
      this,
    );
    code = _is.ColumnString(
      'code',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    hidden = _is.ColumnBool(
      'hidden',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RedemptionDocUpdateTable updateTable;

  late final _is.ColumnString userId;

  late final _is.ColumnString userName;

  late final _is.ColumnString perkId;

  late final _is.ColumnString perkName;

  late final _is.ColumnInt pointsCost;

  late final _is.ColumnString code;

  late final _is.ColumnString status;

  late final _is.ColumnBool hidden;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    userName,
    perkId,
    perkName,
    pointsCost,
    code,
    status,
    hidden,
    createdAt,
  ];
}

class RedemptionDocInclude extends _is.IncludeObject {
  RedemptionDocInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RedemptionDoc.t;
}

class RedemptionDocIncludeList extends _is.IncludeList {
  RedemptionDocIncludeList._({
    _is.WhereExpressionBuilder<RedemptionDocTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RedemptionDoc.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RedemptionDoc.t;
}

class RedemptionDocRepository {
  const RedemptionDocRepository._();

  /// Returns a list of [RedemptionDoc]s matching the given query parameters.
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
  Future<List<RedemptionDoc>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RedemptionDocTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RedemptionDocTable>? orderBy,
    _is.OrderByListBuilder<RedemptionDocTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RedemptionDoc>(
      where: where?.call(RedemptionDoc.t),
      orderBy: orderBy?.call(RedemptionDoc.t),
      orderByList: orderByList?.call(RedemptionDoc.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RedemptionDoc]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RedemptionDoc.t`.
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
  _ida.Stream<List<RedemptionDoc>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RedemptionDocTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RedemptionDocTable>? orderBy,
    _is.OrderByListBuilder<RedemptionDocTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RedemptionDoc>(
      where: where?.call(RedemptionDoc.t),
      orderBy: orderBy?.call(RedemptionDoc.t),
      orderByList: orderByList?.call(RedemptionDoc.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RedemptionDoc] matching the given query parameters.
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
  Future<RedemptionDoc?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RedemptionDocTable>? where,
    int? offset,
    _is.OrderByBuilder<RedemptionDocTable>? orderBy,
    _is.OrderByListBuilder<RedemptionDocTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RedemptionDoc>(
      where: where?.call(RedemptionDoc.t),
      orderBy: orderBy?.call(RedemptionDoc.t),
      orderByList: orderByList?.call(RedemptionDoc.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RedemptionDoc] by its [id] or null if no such row exists.
  Future<RedemptionDoc?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RedemptionDoc>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RedemptionDoc]s in the list and returns the inserted rows.
  ///
  /// The returned [RedemptionDoc]s will have their `id` fields set.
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
  Future<List<RedemptionDoc>> insert(
    _is.DatabaseSession session,
    List<RedemptionDoc> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RedemptionDoc>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RedemptionDoc] and returns the inserted row.
  ///
  /// The returned [RedemptionDoc] will have its `id` field set.
  Future<RedemptionDoc> insertRow(
    _is.DatabaseSession session,
    RedemptionDoc row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RedemptionDoc>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RedemptionDoc]s in the list and returns the resulting rows.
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
  /// The returned [RedemptionDoc]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RedemptionDoc>> upsert(
    _is.DatabaseSession session,
    List<RedemptionDoc> rows, {
    required _is.ColumnSelections<RedemptionDocTable> conflictColumns,
    _is.ColumnSelections<RedemptionDocTable>? updateColumns,
    _is.WhereExpressionBuilder<RedemptionDocTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RedemptionDoc>(
      rows,
      conflictColumns: conflictColumns(RedemptionDoc.t),
      updateColumns: updateColumns?.call(RedemptionDoc.t),
      updateWhere: updateWhere?.call(RedemptionDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RedemptionDoc] and returns the resulting row.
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
  /// The returned [RedemptionDoc] will have its `id` field set.
  Future<RedemptionDoc?> upsertRow(
    _is.DatabaseSession session,
    RedemptionDoc row, {
    required _is.ColumnSelections<RedemptionDocTable> conflictColumns,
    _is.ColumnSelections<RedemptionDocTable>? updateColumns,
    _is.WhereExpressionBuilder<RedemptionDocTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RedemptionDoc>(
      row,
      conflictColumns: conflictColumns(RedemptionDoc.t),
      updateColumns: updateColumns?.call(RedemptionDoc.t),
      updateWhere: updateWhere?.call(RedemptionDoc.t),
      transaction: transaction,
    );
  }

  /// Updates all [RedemptionDoc]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RedemptionDoc>> update(
    _is.DatabaseSession session,
    List<RedemptionDoc> rows, {
    _is.ColumnSelections<RedemptionDocTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RedemptionDoc>(
      rows,
      columns: columns?.call(RedemptionDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RedemptionDoc]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RedemptionDoc> updateRow(
    _is.DatabaseSession session,
    RedemptionDoc row, {
    _is.ColumnSelections<RedemptionDocTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RedemptionDoc>(
      row,
      columns: columns?.call(RedemptionDoc.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RedemptionDoc] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RedemptionDoc?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RedemptionDocUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RedemptionDoc>(
      id,
      columnValues: columnValues(RedemptionDoc.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RedemptionDoc]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RedemptionDoc>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RedemptionDocUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RedemptionDocTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RedemptionDocTable>? orderBy,
    _is.OrderByListBuilder<RedemptionDocTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RedemptionDoc>(
      columnValues: columnValues(RedemptionDoc.t.updateTable),
      where: where(RedemptionDoc.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RedemptionDoc.t),
      orderByList: orderByList?.call(RedemptionDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RedemptionDoc]s in the list and returns the deleted rows.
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
  Future<List<RedemptionDoc>> delete(
    _is.DatabaseSession session,
    List<RedemptionDoc> rows, {
    _is.OrderByBuilder<RedemptionDocTable>? orderBy,
    _is.OrderByListBuilder<RedemptionDocTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RedemptionDoc>(
      rows,
      orderBy: orderBy?.call(RedemptionDoc.t),
      orderByList: orderByList?.call(RedemptionDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RedemptionDoc].
  Future<RedemptionDoc> deleteRow(
    _is.DatabaseSession session,
    RedemptionDoc row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RedemptionDoc>(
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
  Future<List<RedemptionDoc>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RedemptionDocTable> where,
    _is.OrderByBuilder<RedemptionDocTable>? orderBy,
    _is.OrderByListBuilder<RedemptionDocTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RedemptionDoc>(
      where: where(RedemptionDoc.t),
      orderBy: orderBy?.call(RedemptionDoc.t),
      orderByList: orderByList?.call(RedemptionDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RedemptionDocTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RedemptionDoc>(
      where: where?.call(RedemptionDoc.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RedemptionDoc] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RedemptionDocTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RedemptionDoc>(
      where: where(RedemptionDoc.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
