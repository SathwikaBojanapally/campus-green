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

abstract class UserDoc
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserDoc._({
    this.id,
    required this.email,
    required this.name,
    required this.photoUrl,
    required this.department,
    required this.year,
    required this.lifetimePoints,
    required this.lifetimeCo2,
    required this.pointsSpent,
    required this.createdAt,
    required this.onboarded,
  });

  factory UserDoc({
    int? id,
    required String email,
    required String name,
    required String photoUrl,
    required String department,
    required String year,
    required int lifetimePoints,
    required double lifetimeCo2,
    required int pointsSpent,
    required DateTime createdAt,
    required bool onboarded,
  }) = _UserDocImpl;

  factory UserDoc.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserDoc(
      id: jsonSerialization['id'] as int?,
      email: jsonSerialization['email'] as String,
      name: jsonSerialization['name'] as String,
      photoUrl: jsonSerialization['photoUrl'] as String,
      department: jsonSerialization['department'] as String,
      year: jsonSerialization['year'] as String,
      lifetimePoints: jsonSerialization['lifetimePoints'] as int,
      lifetimeCo2: (jsonSerialization['lifetimeCo2'] as num).toDouble(),
      pointsSpent: jsonSerialization['pointsSpent'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      onboarded: _is.BoolJsonExtension.fromJson(jsonSerialization['onboarded']),
    );
  }

  static final t = UserDocTable();

  static const db = UserDocRepository._();

  @override
  int? id;

  String email;

  String name;

  String photoUrl;

  String department;

  String year;

  int lifetimePoints;

  double lifetimeCo2;

  int pointsSpent;

  DateTime createdAt;

  bool onboarded;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserDoc]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserDoc copyWith({
    int? id,
    String? email,
    String? name,
    String? photoUrl,
    String? department,
    String? year,
    int? lifetimePoints,
    double? lifetimeCo2,
    int? pointsSpent,
    DateTime? createdAt,
    bool? onboarded,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserDoc',
      if (id != null) 'id': id,
      'email': email,
      'name': name,
      'photoUrl': photoUrl,
      'department': department,
      'year': year,
      'lifetimePoints': lifetimePoints,
      'lifetimeCo2': lifetimeCo2,
      'pointsSpent': pointsSpent,
      'createdAt': createdAt.toJson(),
      'onboarded': onboarded,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserDoc',
      if (id != null) 'id': id,
      'email': email,
      'name': name,
      'photoUrl': photoUrl,
      'department': department,
      'year': year,
      'lifetimePoints': lifetimePoints,
      'lifetimeCo2': lifetimeCo2,
      'pointsSpent': pointsSpent,
      'createdAt': createdAt.toJson(),
      'onboarded': onboarded,
    };
  }

  static UserDocInclude include() {
    return UserDocInclude._();
  }

  static UserDocIncludeList includeList({
    _is.WhereExpressionBuilder<UserDocTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserDocTable>? orderBy,
    _is.OrderByListBuilder<UserDocTable>? orderByList,
    UserDocInclude? include,
  }) {
    return UserDocIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserDoc.t),
      orderByList: orderByList?.call(UserDoc.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserDocImpl extends UserDoc {
  _UserDocImpl({
    int? id,
    required String email,
    required String name,
    required String photoUrl,
    required String department,
    required String year,
    required int lifetimePoints,
    required double lifetimeCo2,
    required int pointsSpent,
    required DateTime createdAt,
    required bool onboarded,
  }) : super._(
         id: id,
         email: email,
         name: name,
         photoUrl: photoUrl,
         department: department,
         year: year,
         lifetimePoints: lifetimePoints,
         lifetimeCo2: lifetimeCo2,
         pointsSpent: pointsSpent,
         createdAt: createdAt,
         onboarded: onboarded,
       );

  /// Returns a shallow copy of this [UserDoc]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserDoc copyWith({
    Object? id = _Undefined,
    String? email,
    String? name,
    String? photoUrl,
    String? department,
    String? year,
    int? lifetimePoints,
    double? lifetimeCo2,
    int? pointsSpent,
    DateTime? createdAt,
    bool? onboarded,
  }) {
    return UserDoc(
      id: id is int? ? id : this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      photoUrl: photoUrl ?? this.photoUrl,
      department: department ?? this.department,
      year: year ?? this.year,
      lifetimePoints: lifetimePoints ?? this.lifetimePoints,
      lifetimeCo2: lifetimeCo2 ?? this.lifetimeCo2,
      pointsSpent: pointsSpent ?? this.pointsSpent,
      createdAt: createdAt ?? this.createdAt,
      onboarded: onboarded ?? this.onboarded,
    );
  }
}

class UserDocUpdateTable extends _is.UpdateTable<UserDocTable> {
  UserDocUpdateTable(super.table);

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> photoUrl(String value) => _is.ColumnValue(
    table.photoUrl,
    value,
  );

  _is.ColumnValue<String, String> department(String value) => _is.ColumnValue(
    table.department,
    value,
  );

  _is.ColumnValue<String, String> year(String value) => _is.ColumnValue(
    table.year,
    value,
  );

  _is.ColumnValue<int, int> lifetimePoints(int value) => _is.ColumnValue(
    table.lifetimePoints,
    value,
  );

  _is.ColumnValue<double, double> lifetimeCo2(double value) => _is.ColumnValue(
    table.lifetimeCo2,
    value,
  );

  _is.ColumnValue<int, int> pointsSpent(int value) => _is.ColumnValue(
    table.pointsSpent,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<bool, bool> onboarded(bool value) => _is.ColumnValue(
    table.onboarded,
    value,
  );
}

class UserDocTable extends _is.Table<int?> {
  UserDocTable({super.tableRelation}) : super(tableName: 'user_doc') {
    updateTable = UserDocUpdateTable(this);
    email = _is.ColumnString(
      'email',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    photoUrl = _is.ColumnString(
      'photoUrl',
      this,
    );
    department = _is.ColumnString(
      'department',
      this,
    );
    year = _is.ColumnString(
      'year',
      this,
    );
    lifetimePoints = _is.ColumnInt(
      'lifetimePoints',
      this,
    );
    lifetimeCo2 = _is.ColumnDouble(
      'lifetimeCo2',
      this,
    );
    pointsSpent = _is.ColumnInt(
      'pointsSpent',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    onboarded = _is.ColumnBool(
      'onboarded',
      this,
    );
  }

  late final UserDocUpdateTable updateTable;

  late final _is.ColumnString email;

  late final _is.ColumnString name;

  late final _is.ColumnString photoUrl;

  late final _is.ColumnString department;

  late final _is.ColumnString year;

  late final _is.ColumnInt lifetimePoints;

  late final _is.ColumnDouble lifetimeCo2;

  late final _is.ColumnInt pointsSpent;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnBool onboarded;

  @override
  List<_is.Column> get columns => [
    id,
    email,
    name,
    photoUrl,
    department,
    year,
    lifetimePoints,
    lifetimeCo2,
    pointsSpent,
    createdAt,
    onboarded,
  ];
}

class UserDocInclude extends _is.IncludeObject {
  UserDocInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserDoc.t;
}

class UserDocIncludeList extends _is.IncludeList {
  UserDocIncludeList._({
    _is.WhereExpressionBuilder<UserDocTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserDoc.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserDoc.t;
}

class UserDocRepository {
  const UserDocRepository._();

  /// Returns a list of [UserDoc]s matching the given query parameters.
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
  Future<List<UserDoc>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserDocTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserDocTable>? orderBy,
    _is.OrderByListBuilder<UserDocTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserDoc>(
      where: where?.call(UserDoc.t),
      orderBy: orderBy?.call(UserDoc.t),
      orderByList: orderByList?.call(UserDoc.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserDoc]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserDoc.t`.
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
  _ida.Stream<List<UserDoc>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserDocTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserDocTable>? orderBy,
    _is.OrderByListBuilder<UserDocTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserDoc>(
      where: where?.call(UserDoc.t),
      orderBy: orderBy?.call(UserDoc.t),
      orderByList: orderByList?.call(UserDoc.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserDoc] matching the given query parameters.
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
  Future<UserDoc?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserDocTable>? where,
    int? offset,
    _is.OrderByBuilder<UserDocTable>? orderBy,
    _is.OrderByListBuilder<UserDocTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserDoc>(
      where: where?.call(UserDoc.t),
      orderBy: orderBy?.call(UserDoc.t),
      orderByList: orderByList?.call(UserDoc.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserDoc] by its [id] or null if no such row exists.
  Future<UserDoc?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserDoc>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserDoc]s in the list and returns the inserted rows.
  ///
  /// The returned [UserDoc]s will have their `id` fields set.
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
  Future<List<UserDoc>> insert(
    _is.DatabaseSession session,
    List<UserDoc> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserDoc>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserDoc] and returns the inserted row.
  ///
  /// The returned [UserDoc] will have its `id` field set.
  Future<UserDoc> insertRow(
    _is.DatabaseSession session,
    UserDoc row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserDoc>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserDoc]s in the list and returns the resulting rows.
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
  /// The returned [UserDoc]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserDoc>> upsert(
    _is.DatabaseSession session,
    List<UserDoc> rows, {
    required _is.ColumnSelections<UserDocTable> conflictColumns,
    _is.ColumnSelections<UserDocTable>? updateColumns,
    _is.WhereExpressionBuilder<UserDocTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserDoc>(
      rows,
      conflictColumns: conflictColumns(UserDoc.t),
      updateColumns: updateColumns?.call(UserDoc.t),
      updateWhere: updateWhere?.call(UserDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserDoc] and returns the resulting row.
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
  /// The returned [UserDoc] will have its `id` field set.
  Future<UserDoc?> upsertRow(
    _is.DatabaseSession session,
    UserDoc row, {
    required _is.ColumnSelections<UserDocTable> conflictColumns,
    _is.ColumnSelections<UserDocTable>? updateColumns,
    _is.WhereExpressionBuilder<UserDocTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserDoc>(
      row,
      conflictColumns: conflictColumns(UserDoc.t),
      updateColumns: updateColumns?.call(UserDoc.t),
      updateWhere: updateWhere?.call(UserDoc.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserDoc]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserDoc>> update(
    _is.DatabaseSession session,
    List<UserDoc> rows, {
    _is.ColumnSelections<UserDocTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserDoc>(
      rows,
      columns: columns?.call(UserDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserDoc]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserDoc> updateRow(
    _is.DatabaseSession session,
    UserDoc row, {
    _is.ColumnSelections<UserDocTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserDoc>(
      row,
      columns: columns?.call(UserDoc.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserDoc] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserDoc?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserDocUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserDoc>(
      id,
      columnValues: columnValues(UserDoc.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserDoc]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserDoc>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserDocUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserDocTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserDocTable>? orderBy,
    _is.OrderByListBuilder<UserDocTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserDoc>(
      columnValues: columnValues(UserDoc.t.updateTable),
      where: where(UserDoc.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserDoc.t),
      orderByList: orderByList?.call(UserDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserDoc]s in the list and returns the deleted rows.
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
  Future<List<UserDoc>> delete(
    _is.DatabaseSession session,
    List<UserDoc> rows, {
    _is.OrderByBuilder<UserDocTable>? orderBy,
    _is.OrderByListBuilder<UserDocTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserDoc>(
      rows,
      orderBy: orderBy?.call(UserDoc.t),
      orderByList: orderByList?.call(UserDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserDoc].
  Future<UserDoc> deleteRow(
    _is.DatabaseSession session,
    UserDoc row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserDoc>(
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
  Future<List<UserDoc>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserDocTable> where,
    _is.OrderByBuilder<UserDocTable>? orderBy,
    _is.OrderByListBuilder<UserDocTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserDoc>(
      where: where(UserDoc.t),
      orderBy: orderBy?.call(UserDoc.t),
      orderByList: orderByList?.call(UserDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserDocTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserDoc>(
      where: where?.call(UserDoc.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserDoc] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserDocTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserDoc>(
      where: where(UserDoc.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
