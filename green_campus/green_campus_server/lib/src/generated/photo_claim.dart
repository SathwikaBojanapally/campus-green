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

abstract class PhotoClaim
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PhotoClaim._({
    this.id,
    required this.photoHash,
    required this.userId,
    required this.createdAt,
  });

  factory PhotoClaim({
    int? id,
    required String photoHash,
    required String userId,
    required DateTime createdAt,
  }) = _PhotoClaimImpl;

  factory PhotoClaim.fromJson(Map<String, dynamic> jsonSerialization) {
    return PhotoClaim(
      id: jsonSerialization['id'] as int?,
      photoHash: jsonSerialization['photoHash'] as String,
      userId: jsonSerialization['userId'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = PhotoClaimTable();

  static const db = PhotoClaimRepository._();

  @override
  int? id;

  String photoHash;

  String userId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PhotoClaim]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PhotoClaim copyWith({
    int? id,
    String? photoHash,
    String? userId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PhotoClaim',
      if (id != null) 'id': id,
      'photoHash': photoHash,
      'userId': userId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PhotoClaim',
      if (id != null) 'id': id,
      'photoHash': photoHash,
      'userId': userId,
      'createdAt': createdAt.toJson(),
    };
  }

  static PhotoClaimInclude include() {
    return PhotoClaimInclude._();
  }

  static PhotoClaimIncludeList includeList({
    _is.WhereExpressionBuilder<PhotoClaimTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PhotoClaimTable>? orderBy,
    _is.OrderByListBuilder<PhotoClaimTable>? orderByList,
    PhotoClaimInclude? include,
  }) {
    return PhotoClaimIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PhotoClaim.t),
      orderByList: orderByList?.call(PhotoClaim.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PhotoClaimImpl extends PhotoClaim {
  _PhotoClaimImpl({
    int? id,
    required String photoHash,
    required String userId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         photoHash: photoHash,
         userId: userId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PhotoClaim]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PhotoClaim copyWith({
    Object? id = _Undefined,
    String? photoHash,
    String? userId,
    DateTime? createdAt,
  }) {
    return PhotoClaim(
      id: id is int? ? id : this.id,
      photoHash: photoHash ?? this.photoHash,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PhotoClaimUpdateTable extends _is.UpdateTable<PhotoClaimTable> {
  PhotoClaimUpdateTable(super.table);

  _is.ColumnValue<String, String> photoHash(String value) => _is.ColumnValue(
    table.photoHash,
    value,
  );

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PhotoClaimTable extends _is.Table<int?> {
  PhotoClaimTable({super.tableRelation}) : super(tableName: 'photo_claim') {
    updateTable = PhotoClaimUpdateTable(this);
    photoHash = _is.ColumnString(
      'photoHash',
      this,
    );
    userId = _is.ColumnString(
      'userId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final PhotoClaimUpdateTable updateTable;

  late final _is.ColumnString photoHash;

  late final _is.ColumnString userId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    photoHash,
    userId,
    createdAt,
  ];
}

class PhotoClaimInclude extends _is.IncludeObject {
  PhotoClaimInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PhotoClaim.t;
}

class PhotoClaimIncludeList extends _is.IncludeList {
  PhotoClaimIncludeList._({
    _is.WhereExpressionBuilder<PhotoClaimTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PhotoClaim.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PhotoClaim.t;
}

class PhotoClaimRepository {
  const PhotoClaimRepository._();

  /// Returns a list of [PhotoClaim]s matching the given query parameters.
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
  Future<List<PhotoClaim>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PhotoClaimTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PhotoClaimTable>? orderBy,
    _is.OrderByListBuilder<PhotoClaimTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PhotoClaim>(
      where: where?.call(PhotoClaim.t),
      orderBy: orderBy?.call(PhotoClaim.t),
      orderByList: orderByList?.call(PhotoClaim.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PhotoClaim]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PhotoClaim.t`.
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
  _ida.Stream<List<PhotoClaim>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PhotoClaimTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PhotoClaimTable>? orderBy,
    _is.OrderByListBuilder<PhotoClaimTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PhotoClaim>(
      where: where?.call(PhotoClaim.t),
      orderBy: orderBy?.call(PhotoClaim.t),
      orderByList: orderByList?.call(PhotoClaim.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PhotoClaim] matching the given query parameters.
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
  Future<PhotoClaim?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PhotoClaimTable>? where,
    int? offset,
    _is.OrderByBuilder<PhotoClaimTable>? orderBy,
    _is.OrderByListBuilder<PhotoClaimTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PhotoClaim>(
      where: where?.call(PhotoClaim.t),
      orderBy: orderBy?.call(PhotoClaim.t),
      orderByList: orderByList?.call(PhotoClaim.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PhotoClaim] by its [id] or null if no such row exists.
  Future<PhotoClaim?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PhotoClaim>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PhotoClaim]s in the list and returns the inserted rows.
  ///
  /// The returned [PhotoClaim]s will have their `id` fields set.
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
  Future<List<PhotoClaim>> insert(
    _is.DatabaseSession session,
    List<PhotoClaim> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PhotoClaim>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PhotoClaim] and returns the inserted row.
  ///
  /// The returned [PhotoClaim] will have its `id` field set.
  Future<PhotoClaim> insertRow(
    _is.DatabaseSession session,
    PhotoClaim row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PhotoClaim>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PhotoClaim]s in the list and returns the resulting rows.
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
  /// The returned [PhotoClaim]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PhotoClaim>> upsert(
    _is.DatabaseSession session,
    List<PhotoClaim> rows, {
    required _is.ColumnSelections<PhotoClaimTable> conflictColumns,
    _is.ColumnSelections<PhotoClaimTable>? updateColumns,
    _is.WhereExpressionBuilder<PhotoClaimTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PhotoClaim>(
      rows,
      conflictColumns: conflictColumns(PhotoClaim.t),
      updateColumns: updateColumns?.call(PhotoClaim.t),
      updateWhere: updateWhere?.call(PhotoClaim.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PhotoClaim] and returns the resulting row.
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
  /// The returned [PhotoClaim] will have its `id` field set.
  Future<PhotoClaim?> upsertRow(
    _is.DatabaseSession session,
    PhotoClaim row, {
    required _is.ColumnSelections<PhotoClaimTable> conflictColumns,
    _is.ColumnSelections<PhotoClaimTable>? updateColumns,
    _is.WhereExpressionBuilder<PhotoClaimTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PhotoClaim>(
      row,
      conflictColumns: conflictColumns(PhotoClaim.t),
      updateColumns: updateColumns?.call(PhotoClaim.t),
      updateWhere: updateWhere?.call(PhotoClaim.t),
      transaction: transaction,
    );
  }

  /// Updates all [PhotoClaim]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PhotoClaim>> update(
    _is.DatabaseSession session,
    List<PhotoClaim> rows, {
    _is.ColumnSelections<PhotoClaimTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PhotoClaim>(
      rows,
      columns: columns?.call(PhotoClaim.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PhotoClaim]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PhotoClaim> updateRow(
    _is.DatabaseSession session,
    PhotoClaim row, {
    _is.ColumnSelections<PhotoClaimTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PhotoClaim>(
      row,
      columns: columns?.call(PhotoClaim.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PhotoClaim] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PhotoClaim?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PhotoClaimUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PhotoClaim>(
      id,
      columnValues: columnValues(PhotoClaim.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PhotoClaim]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PhotoClaim>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PhotoClaimUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PhotoClaimTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PhotoClaimTable>? orderBy,
    _is.OrderByListBuilder<PhotoClaimTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PhotoClaim>(
      columnValues: columnValues(PhotoClaim.t.updateTable),
      where: where(PhotoClaim.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PhotoClaim.t),
      orderByList: orderByList?.call(PhotoClaim.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PhotoClaim]s in the list and returns the deleted rows.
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
  Future<List<PhotoClaim>> delete(
    _is.DatabaseSession session,
    List<PhotoClaim> rows, {
    _is.OrderByBuilder<PhotoClaimTable>? orderBy,
    _is.OrderByListBuilder<PhotoClaimTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PhotoClaim>(
      rows,
      orderBy: orderBy?.call(PhotoClaim.t),
      orderByList: orderByList?.call(PhotoClaim.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PhotoClaim].
  Future<PhotoClaim> deleteRow(
    _is.DatabaseSession session,
    PhotoClaim row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PhotoClaim>(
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
  Future<List<PhotoClaim>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PhotoClaimTable> where,
    _is.OrderByBuilder<PhotoClaimTable>? orderBy,
    _is.OrderByListBuilder<PhotoClaimTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PhotoClaim>(
      where: where(PhotoClaim.t),
      orderBy: orderBy?.call(PhotoClaim.t),
      orderByList: orderByList?.call(PhotoClaim.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PhotoClaimTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PhotoClaim>(
      where: where?.call(PhotoClaim.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PhotoClaim] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PhotoClaimTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PhotoClaim>(
      where: where(PhotoClaim.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
