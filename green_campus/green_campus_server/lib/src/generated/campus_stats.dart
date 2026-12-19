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

abstract class CampusStats
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CampusStats._({
    this.id,
    required this.totalCo2,
    required this.totalActions,
    required this.carpoolCo2,
    required this.wetWastePotentialCo2,
  });

  factory CampusStats({
    int? id,
    required double totalCo2,
    required int totalActions,
    required double carpoolCo2,
    required double wetWastePotentialCo2,
  }) = _CampusStatsImpl;

  factory CampusStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusStats(
      id: jsonSerialization['id'] as int?,
      totalCo2: (jsonSerialization['totalCo2'] as num).toDouble(),
      totalActions: jsonSerialization['totalActions'] as int,
      carpoolCo2: (jsonSerialization['carpoolCo2'] as num).toDouble(),
      wetWastePotentialCo2: (jsonSerialization['wetWastePotentialCo2'] as num)
          .toDouble(),
    );
  }

  static final t = CampusStatsTable();

  static const db = CampusStatsRepository._();

  @override
  int? id;

  double totalCo2;

  int totalActions;

  double carpoolCo2;

  double wetWastePotentialCo2;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CampusStats]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CampusStats copyWith({
    int? id,
    double? totalCo2,
    int? totalActions,
    double? carpoolCo2,
    double? wetWastePotentialCo2,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusStats',
      if (id != null) 'id': id,
      'totalCo2': totalCo2,
      'totalActions': totalActions,
      'carpoolCo2': carpoolCo2,
      'wetWastePotentialCo2': wetWastePotentialCo2,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusStats',
      if (id != null) 'id': id,
      'totalCo2': totalCo2,
      'totalActions': totalActions,
      'carpoolCo2': carpoolCo2,
      'wetWastePotentialCo2': wetWastePotentialCo2,
    };
  }

  static CampusStatsInclude include() {
    return CampusStatsInclude._();
  }

  static CampusStatsIncludeList includeList({
    _is.WhereExpressionBuilder<CampusStatsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusStatsTable>? orderBy,
    _is.OrderByListBuilder<CampusStatsTable>? orderByList,
    CampusStatsInclude? include,
  }) {
    return CampusStatsIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusStats.t),
      orderByList: orderByList?.call(CampusStats.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusStatsImpl extends CampusStats {
  _CampusStatsImpl({
    int? id,
    required double totalCo2,
    required int totalActions,
    required double carpoolCo2,
    required double wetWastePotentialCo2,
  }) : super._(
         id: id,
         totalCo2: totalCo2,
         totalActions: totalActions,
         carpoolCo2: carpoolCo2,
         wetWastePotentialCo2: wetWastePotentialCo2,
       );

  /// Returns a shallow copy of this [CampusStats]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CampusStats copyWith({
    Object? id = _Undefined,
    double? totalCo2,
    int? totalActions,
    double? carpoolCo2,
    double? wetWastePotentialCo2,
  }) {
    return CampusStats(
      id: id is int? ? id : this.id,
      totalCo2: totalCo2 ?? this.totalCo2,
      totalActions: totalActions ?? this.totalActions,
      carpoolCo2: carpoolCo2 ?? this.carpoolCo2,
      wetWastePotentialCo2: wetWastePotentialCo2 ?? this.wetWastePotentialCo2,
    );
  }
}

class CampusStatsUpdateTable extends _is.UpdateTable<CampusStatsTable> {
  CampusStatsUpdateTable(super.table);

  _is.ColumnValue<double, double> totalCo2(double value) => _is.ColumnValue(
    table.totalCo2,
    value,
  );

  _is.ColumnValue<int, int> totalActions(int value) => _is.ColumnValue(
    table.totalActions,
    value,
  );

  _is.ColumnValue<double, double> carpoolCo2(double value) => _is.ColumnValue(
    table.carpoolCo2,
    value,
  );

  _is.ColumnValue<double, double> wetWastePotentialCo2(double value) =>
      _is.ColumnValue(
        table.wetWastePotentialCo2,
        value,
      );
}

class CampusStatsTable extends _is.Table<int?> {
  CampusStatsTable({super.tableRelation}) : super(tableName: 'campus_stats') {
    updateTable = CampusStatsUpdateTable(this);
    totalCo2 = _is.ColumnDouble(
      'totalCo2',
      this,
    );
    totalActions = _is.ColumnInt(
      'totalActions',
      this,
    );
    carpoolCo2 = _is.ColumnDouble(
      'carpoolCo2',
      this,
    );
    wetWastePotentialCo2 = _is.ColumnDouble(
      'wetWastePotentialCo2',
      this,
    );
  }

  late final CampusStatsUpdateTable updateTable;

  late final _is.ColumnDouble totalCo2;

  late final _is.ColumnInt totalActions;

  late final _is.ColumnDouble carpoolCo2;

  late final _is.ColumnDouble wetWastePotentialCo2;

  @override
  List<_is.Column> get columns => [
    id,
    totalCo2,
    totalActions,
    carpoolCo2,
    wetWastePotentialCo2,
  ];
}

class CampusStatsInclude extends _is.IncludeObject {
  CampusStatsInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CampusStats.t;
}

class CampusStatsIncludeList extends _is.IncludeList {
  CampusStatsIncludeList._({
    _is.WhereExpressionBuilder<CampusStatsTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CampusStats.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CampusStats.t;
}

class CampusStatsRepository {
  const CampusStatsRepository._();

  /// Returns a list of [CampusStats]s matching the given query parameters.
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
  Future<List<CampusStats>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusStatsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusStatsTable>? orderBy,
    _is.OrderByListBuilder<CampusStatsTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CampusStats>(
      where: where?.call(CampusStats.t),
      orderBy: orderBy?.call(CampusStats.t),
      orderByList: orderByList?.call(CampusStats.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CampusStats]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CampusStats.t`.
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
  _ida.Stream<List<CampusStats>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusStatsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusStatsTable>? orderBy,
    _is.OrderByListBuilder<CampusStatsTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CampusStats>(
      where: where?.call(CampusStats.t),
      orderBy: orderBy?.call(CampusStats.t),
      orderByList: orderByList?.call(CampusStats.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CampusStats] matching the given query parameters.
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
  Future<CampusStats?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusStatsTable>? where,
    int? offset,
    _is.OrderByBuilder<CampusStatsTable>? orderBy,
    _is.OrderByListBuilder<CampusStatsTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CampusStats>(
      where: where?.call(CampusStats.t),
      orderBy: orderBy?.call(CampusStats.t),
      orderByList: orderByList?.call(CampusStats.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CampusStats] by its [id] or null if no such row exists.
  Future<CampusStats?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CampusStats>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CampusStats]s in the list and returns the inserted rows.
  ///
  /// The returned [CampusStats]s will have their `id` fields set.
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
  Future<List<CampusStats>> insert(
    _is.DatabaseSession session,
    List<CampusStats> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CampusStats>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CampusStats] and returns the inserted row.
  ///
  /// The returned [CampusStats] will have its `id` field set.
  Future<CampusStats> insertRow(
    _is.DatabaseSession session,
    CampusStats row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CampusStats>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CampusStats]s in the list and returns the resulting rows.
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
  /// The returned [CampusStats]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusStats>> upsert(
    _is.DatabaseSession session,
    List<CampusStats> rows, {
    required _is.ColumnSelections<CampusStatsTable> conflictColumns,
    _is.ColumnSelections<CampusStatsTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusStatsTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CampusStats>(
      rows,
      conflictColumns: conflictColumns(CampusStats.t),
      updateColumns: updateColumns?.call(CampusStats.t),
      updateWhere: updateWhere?.call(CampusStats.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CampusStats] and returns the resulting row.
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
  /// The returned [CampusStats] will have its `id` field set.
  Future<CampusStats?> upsertRow(
    _is.DatabaseSession session,
    CampusStats row, {
    required _is.ColumnSelections<CampusStatsTable> conflictColumns,
    _is.ColumnSelections<CampusStatsTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusStatsTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CampusStats>(
      row,
      conflictColumns: conflictColumns(CampusStats.t),
      updateColumns: updateColumns?.call(CampusStats.t),
      updateWhere: updateWhere?.call(CampusStats.t),
      transaction: transaction,
    );
  }

  /// Updates all [CampusStats]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusStats>> update(
    _is.DatabaseSession session,
    List<CampusStats> rows, {
    _is.ColumnSelections<CampusStatsTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CampusStats>(
      rows,
      columns: columns?.call(CampusStats.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CampusStats]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CampusStats> updateRow(
    _is.DatabaseSession session,
    CampusStats row, {
    _is.ColumnSelections<CampusStatsTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CampusStats>(
      row,
      columns: columns?.call(CampusStats.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CampusStats] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CampusStats?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CampusStatsUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CampusStats>(
      id,
      columnValues: columnValues(CampusStats.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CampusStats]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusStats>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CampusStatsUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CampusStatsTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusStatsTable>? orderBy,
    _is.OrderByListBuilder<CampusStatsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CampusStats>(
      columnValues: columnValues(CampusStats.t.updateTable),
      where: where(CampusStats.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusStats.t),
      orderByList: orderByList?.call(CampusStats.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CampusStats]s in the list and returns the deleted rows.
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
  Future<List<CampusStats>> delete(
    _is.DatabaseSession session,
    List<CampusStats> rows, {
    _is.OrderByBuilder<CampusStatsTable>? orderBy,
    _is.OrderByListBuilder<CampusStatsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CampusStats>(
      rows,
      orderBy: orderBy?.call(CampusStats.t),
      orderByList: orderByList?.call(CampusStats.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CampusStats].
  Future<CampusStats> deleteRow(
    _is.DatabaseSession session,
    CampusStats row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CampusStats>(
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
  Future<List<CampusStats>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusStatsTable> where,
    _is.OrderByBuilder<CampusStatsTable>? orderBy,
    _is.OrderByListBuilder<CampusStatsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CampusStats>(
      where: where(CampusStats.t),
      orderBy: orderBy?.call(CampusStats.t),
      orderByList: orderByList?.call(CampusStats.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusStatsTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CampusStats>(
      where: where?.call(CampusStats.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CampusStats] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusStatsTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CampusStats>(
      where: where(CampusStats.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
