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

abstract class ActionDoc
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ActionDoc._({
    this.id,
    required this.userId,
    required this.userName,
    required this.actionType,
    required this.co2Saved,
    required this.points,
    required this.proofPhotoUrl,
    required this.status,
    required this.createdAt,
    this.bin,
    this.detail,
    this.flaggedAt,
  });

  factory ActionDoc({
    int? id,
    required String userId,
    required String userName,
    required String actionType,
    required double co2Saved,
    required int points,
    required String proofPhotoUrl,
    required String status,
    required DateTime createdAt,
    String? bin,
    String? detail,
    DateTime? flaggedAt,
  }) = _ActionDocImpl;

  factory ActionDoc.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActionDoc(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      userName: jsonSerialization['userName'] as String,
      actionType: jsonSerialization['actionType'] as String,
      co2Saved: (jsonSerialization['co2Saved'] as num).toDouble(),
      points: jsonSerialization['points'] as int,
      proofPhotoUrl: jsonSerialization['proofPhotoUrl'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      bin: jsonSerialization['bin'] as String?,
      detail: jsonSerialization['detail'] as String?,
      flaggedAt: jsonSerialization['flaggedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['flaggedAt']),
    );
  }

  static final t = ActionDocTable();

  static const db = ActionDocRepository._();

  @override
  int? id;

  String userId;

  String userName;

  String actionType;

  double co2Saved;

  int points;

  String proofPhotoUrl;

  String status;

  DateTime createdAt;

  String? bin;

  String? detail;

  DateTime? flaggedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ActionDoc]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ActionDoc copyWith({
    int? id,
    String? userId,
    String? userName,
    String? actionType,
    double? co2Saved,
    int? points,
    String? proofPhotoUrl,
    String? status,
    DateTime? createdAt,
    String? bin,
    String? detail,
    DateTime? flaggedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActionDoc',
      if (id != null) 'id': id,
      'userId': userId,
      'userName': userName,
      'actionType': actionType,
      'co2Saved': co2Saved,
      'points': points,
      'proofPhotoUrl': proofPhotoUrl,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (bin != null) 'bin': bin,
      if (detail != null) 'detail': detail,
      if (flaggedAt != null) 'flaggedAt': flaggedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActionDoc',
      if (id != null) 'id': id,
      'userId': userId,
      'userName': userName,
      'actionType': actionType,
      'co2Saved': co2Saved,
      'points': points,
      'proofPhotoUrl': proofPhotoUrl,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (bin != null) 'bin': bin,
      if (detail != null) 'detail': detail,
      if (flaggedAt != null) 'flaggedAt': flaggedAt?.toJson(),
    };
  }

  static ActionDocInclude include() {
    return ActionDocInclude._();
  }

  static ActionDocIncludeList includeList({
    _is.WhereExpressionBuilder<ActionDocTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionDocTable>? orderBy,
    _is.OrderByListBuilder<ActionDocTable>? orderByList,
    ActionDocInclude? include,
  }) {
    return ActionDocIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActionDoc.t),
      orderByList: orderByList?.call(ActionDoc.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActionDocImpl extends ActionDoc {
  _ActionDocImpl({
    int? id,
    required String userId,
    required String userName,
    required String actionType,
    required double co2Saved,
    required int points,
    required String proofPhotoUrl,
    required String status,
    required DateTime createdAt,
    String? bin,
    String? detail,
    DateTime? flaggedAt,
  }) : super._(
         id: id,
         userId: userId,
         userName: userName,
         actionType: actionType,
         co2Saved: co2Saved,
         points: points,
         proofPhotoUrl: proofPhotoUrl,
         status: status,
         createdAt: createdAt,
         bin: bin,
         detail: detail,
         flaggedAt: flaggedAt,
       );

  /// Returns a shallow copy of this [ActionDoc]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ActionDoc copyWith({
    Object? id = _Undefined,
    String? userId,
    String? userName,
    String? actionType,
    double? co2Saved,
    int? points,
    String? proofPhotoUrl,
    String? status,
    DateTime? createdAt,
    Object? bin = _Undefined,
    Object? detail = _Undefined,
    DateTime? flaggedAt = const _is.$UndefinedDateTime(),
  }) {
    return ActionDoc(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      actionType: actionType ?? this.actionType,
      co2Saved: co2Saved ?? this.co2Saved,
      points: points ?? this.points,
      proofPhotoUrl: proofPhotoUrl ?? this.proofPhotoUrl,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      bin: bin is String? ? bin : this.bin,
      detail: detail is String? ? detail : this.detail,
      flaggedAt: flaggedAt is _is.UndefinedSentinel
          ? this.flaggedAt
          : flaggedAt,
    );
  }
}

class ActionDocUpdateTable extends _is.UpdateTable<ActionDocTable> {
  ActionDocUpdateTable(super.table);

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> userName(String value) => _is.ColumnValue(
    table.userName,
    value,
  );

  _is.ColumnValue<String, String> actionType(String value) => _is.ColumnValue(
    table.actionType,
    value,
  );

  _is.ColumnValue<double, double> co2Saved(double value) => _is.ColumnValue(
    table.co2Saved,
    value,
  );

  _is.ColumnValue<int, int> points(int value) => _is.ColumnValue(
    table.points,
    value,
  );

  _is.ColumnValue<String, String> proofPhotoUrl(String value) =>
      _is.ColumnValue(
        table.proofPhotoUrl,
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

  _is.ColumnValue<String, String> bin(String? value) => _is.ColumnValue(
    table.bin,
    value,
  );

  _is.ColumnValue<String, String> detail(String? value) => _is.ColumnValue(
    table.detail,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> flaggedAt(DateTime? value) =>
      _is.ColumnValue(
        table.flaggedAt,
        value,
      );
}

class ActionDocTable extends _is.Table<int?> {
  ActionDocTable({super.tableRelation}) : super(tableName: 'action_doc') {
    updateTable = ActionDocUpdateTable(this);
    userId = _is.ColumnString(
      'userId',
      this,
    );
    userName = _is.ColumnString(
      'userName',
      this,
    );
    actionType = _is.ColumnString(
      'actionType',
      this,
    );
    co2Saved = _is.ColumnDouble(
      'co2Saved',
      this,
    );
    points = _is.ColumnInt(
      'points',
      this,
    );
    proofPhotoUrl = _is.ColumnString(
      'proofPhotoUrl',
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
    bin = _is.ColumnString(
      'bin',
      this,
    );
    detail = _is.ColumnString(
      'detail',
      this,
    );
    flaggedAt = _is.ColumnDateTime(
      'flaggedAt',
      this,
    );
  }

  late final ActionDocUpdateTable updateTable;

  late final _is.ColumnString userId;

  late final _is.ColumnString userName;

  late final _is.ColumnString actionType;

  late final _is.ColumnDouble co2Saved;

  late final _is.ColumnInt points;

  late final _is.ColumnString proofPhotoUrl;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnString bin;

  late final _is.ColumnString detail;

  late final _is.ColumnDateTime flaggedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    userName,
    actionType,
    co2Saved,
    points,
    proofPhotoUrl,
    status,
    createdAt,
    bin,
    detail,
    flaggedAt,
  ];
}

class ActionDocInclude extends _is.IncludeObject {
  ActionDocInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ActionDoc.t;
}

class ActionDocIncludeList extends _is.IncludeList {
  ActionDocIncludeList._({
    _is.WhereExpressionBuilder<ActionDocTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ActionDoc.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ActionDoc.t;
}

class ActionDocRepository {
  const ActionDocRepository._();

  /// Returns a list of [ActionDoc]s matching the given query parameters.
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
  Future<List<ActionDoc>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionDocTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionDocTable>? orderBy,
    _is.OrderByListBuilder<ActionDocTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ActionDoc>(
      where: where?.call(ActionDoc.t),
      orderBy: orderBy?.call(ActionDoc.t),
      orderByList: orderByList?.call(ActionDoc.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ActionDoc]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ActionDoc.t`.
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
  _ida.Stream<List<ActionDoc>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionDocTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionDocTable>? orderBy,
    _is.OrderByListBuilder<ActionDocTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ActionDoc>(
      where: where?.call(ActionDoc.t),
      orderBy: orderBy?.call(ActionDoc.t),
      orderByList: orderByList?.call(ActionDoc.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ActionDoc] matching the given query parameters.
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
  Future<ActionDoc?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionDocTable>? where,
    int? offset,
    _is.OrderByBuilder<ActionDocTable>? orderBy,
    _is.OrderByListBuilder<ActionDocTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ActionDoc>(
      where: where?.call(ActionDoc.t),
      orderBy: orderBy?.call(ActionDoc.t),
      orderByList: orderByList?.call(ActionDoc.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ActionDoc] by its [id] or null if no such row exists.
  Future<ActionDoc?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ActionDoc>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ActionDoc]s in the list and returns the inserted rows.
  ///
  /// The returned [ActionDoc]s will have their `id` fields set.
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
  Future<List<ActionDoc>> insert(
    _is.DatabaseSession session,
    List<ActionDoc> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ActionDoc>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ActionDoc] and returns the inserted row.
  ///
  /// The returned [ActionDoc] will have its `id` field set.
  Future<ActionDoc> insertRow(
    _is.DatabaseSession session,
    ActionDoc row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ActionDoc>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ActionDoc]s in the list and returns the resulting rows.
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
  /// The returned [ActionDoc]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionDoc>> upsert(
    _is.DatabaseSession session,
    List<ActionDoc> rows, {
    required _is.ColumnSelections<ActionDocTable> conflictColumns,
    _is.ColumnSelections<ActionDocTable>? updateColumns,
    _is.WhereExpressionBuilder<ActionDocTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ActionDoc>(
      rows,
      conflictColumns: conflictColumns(ActionDoc.t),
      updateColumns: updateColumns?.call(ActionDoc.t),
      updateWhere: updateWhere?.call(ActionDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ActionDoc] and returns the resulting row.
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
  /// The returned [ActionDoc] will have its `id` field set.
  Future<ActionDoc?> upsertRow(
    _is.DatabaseSession session,
    ActionDoc row, {
    required _is.ColumnSelections<ActionDocTable> conflictColumns,
    _is.ColumnSelections<ActionDocTable>? updateColumns,
    _is.WhereExpressionBuilder<ActionDocTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ActionDoc>(
      row,
      conflictColumns: conflictColumns(ActionDoc.t),
      updateColumns: updateColumns?.call(ActionDoc.t),
      updateWhere: updateWhere?.call(ActionDoc.t),
      transaction: transaction,
    );
  }

  /// Updates all [ActionDoc]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionDoc>> update(
    _is.DatabaseSession session,
    List<ActionDoc> rows, {
    _is.ColumnSelections<ActionDocTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ActionDoc>(
      rows,
      columns: columns?.call(ActionDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ActionDoc]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ActionDoc> updateRow(
    _is.DatabaseSession session,
    ActionDoc row, {
    _is.ColumnSelections<ActionDocTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ActionDoc>(
      row,
      columns: columns?.call(ActionDoc.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ActionDoc] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ActionDoc?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ActionDocUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ActionDoc>(
      id,
      columnValues: columnValues(ActionDoc.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ActionDoc]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionDoc>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ActionDocUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ActionDocTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionDocTable>? orderBy,
    _is.OrderByListBuilder<ActionDocTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ActionDoc>(
      columnValues: columnValues(ActionDoc.t.updateTable),
      where: where(ActionDoc.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActionDoc.t),
      orderByList: orderByList?.call(ActionDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ActionDoc]s in the list and returns the deleted rows.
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
  Future<List<ActionDoc>> delete(
    _is.DatabaseSession session,
    List<ActionDoc> rows, {
    _is.OrderByBuilder<ActionDocTable>? orderBy,
    _is.OrderByListBuilder<ActionDocTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ActionDoc>(
      rows,
      orderBy: orderBy?.call(ActionDoc.t),
      orderByList: orderByList?.call(ActionDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ActionDoc].
  Future<ActionDoc> deleteRow(
    _is.DatabaseSession session,
    ActionDoc row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ActionDoc>(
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
  Future<List<ActionDoc>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ActionDocTable> where,
    _is.OrderByBuilder<ActionDocTable>? orderBy,
    _is.OrderByListBuilder<ActionDocTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ActionDoc>(
      where: where(ActionDoc.t),
      orderBy: orderBy?.call(ActionDoc.t),
      orderByList: orderByList?.call(ActionDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionDocTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ActionDoc>(
      where: where?.call(ActionDoc.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ActionDoc] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ActionDocTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ActionDoc>(
      where: where(ActionDoc.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
