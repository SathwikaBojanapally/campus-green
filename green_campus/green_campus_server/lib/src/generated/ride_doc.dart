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

abstract class RideDoc
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideDoc._({
    this.id,
    required this.driverId,
    required this.driverName,
    required this.fromId,
    required this.toId,
    required this.departAt,
    required this.seatsTotal,
    required this.seatsLeft,
    required this.ridersJson,
    required this.status,
    required this.confirmationsJson,
    required this.awardedJson,
    required this.distanceKm,
    required this.co2PerRider,
    required this.meetingPlace,
    required this.vehicleNumber,
    required this.createdAt,
  });

  factory RideDoc({
    int? id,
    required String driverId,
    required String driverName,
    required String fromId,
    required String toId,
    required DateTime departAt,
    required int seatsTotal,
    required int seatsLeft,
    required String ridersJson,
    required String status,
    required String confirmationsJson,
    required String awardedJson,
    required double distanceKm,
    required double co2PerRider,
    required String meetingPlace,
    required String vehicleNumber,
    required DateTime createdAt,
  }) = _RideDocImpl;

  factory RideDoc.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideDoc(
      id: jsonSerialization['id'] as int?,
      driverId: jsonSerialization['driverId'] as String,
      driverName: jsonSerialization['driverName'] as String,
      fromId: jsonSerialization['fromId'] as String,
      toId: jsonSerialization['toId'] as String,
      departAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['departAt'],
      ),
      seatsTotal: jsonSerialization['seatsTotal'] as int,
      seatsLeft: jsonSerialization['seatsLeft'] as int,
      ridersJson: jsonSerialization['ridersJson'] as String,
      status: jsonSerialization['status'] as String,
      confirmationsJson: jsonSerialization['confirmationsJson'] as String,
      awardedJson: jsonSerialization['awardedJson'] as String,
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      co2PerRider: (jsonSerialization['co2PerRider'] as num).toDouble(),
      meetingPlace: jsonSerialization['meetingPlace'] as String,
      vehicleNumber: jsonSerialization['vehicleNumber'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RideDocTable();

  static const db = RideDocRepository._();

  @override
  int? id;

  String driverId;

  String driverName;

  String fromId;

  String toId;

  DateTime departAt;

  int seatsTotal;

  int seatsLeft;

  String ridersJson;

  String status;

  String confirmationsJson;

  String awardedJson;

  double distanceKm;

  double co2PerRider;

  String meetingPlace;

  String vehicleNumber;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideDoc]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideDoc copyWith({
    int? id,
    String? driverId,
    String? driverName,
    String? fromId,
    String? toId,
    DateTime? departAt,
    int? seatsTotal,
    int? seatsLeft,
    String? ridersJson,
    String? status,
    String? confirmationsJson,
    String? awardedJson,
    double? distanceKm,
    double? co2PerRider,
    String? meetingPlace,
    String? vehicleNumber,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideDoc',
      if (id != null) 'id': id,
      'driverId': driverId,
      'driverName': driverName,
      'fromId': fromId,
      'toId': toId,
      'departAt': departAt.toJson(),
      'seatsTotal': seatsTotal,
      'seatsLeft': seatsLeft,
      'ridersJson': ridersJson,
      'status': status,
      'confirmationsJson': confirmationsJson,
      'awardedJson': awardedJson,
      'distanceKm': distanceKm,
      'co2PerRider': co2PerRider,
      'meetingPlace': meetingPlace,
      'vehicleNumber': vehicleNumber,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideDoc',
      if (id != null) 'id': id,
      'driverId': driverId,
      'driverName': driverName,
      'fromId': fromId,
      'toId': toId,
      'departAt': departAt.toJson(),
      'seatsTotal': seatsTotal,
      'seatsLeft': seatsLeft,
      'ridersJson': ridersJson,
      'status': status,
      'confirmationsJson': confirmationsJson,
      'awardedJson': awardedJson,
      'distanceKm': distanceKm,
      'co2PerRider': co2PerRider,
      'meetingPlace': meetingPlace,
      'vehicleNumber': vehicleNumber,
      'createdAt': createdAt.toJson(),
    };
  }

  static RideDocInclude include() {
    return RideDocInclude._();
  }

  static RideDocIncludeList includeList({
    _is.WhereExpressionBuilder<RideDocTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDocTable>? orderBy,
    _is.OrderByListBuilder<RideDocTable>? orderByList,
    RideDocInclude? include,
  }) {
    return RideDocIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideDoc.t),
      orderByList: orderByList?.call(RideDoc.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideDocImpl extends RideDoc {
  _RideDocImpl({
    int? id,
    required String driverId,
    required String driverName,
    required String fromId,
    required String toId,
    required DateTime departAt,
    required int seatsTotal,
    required int seatsLeft,
    required String ridersJson,
    required String status,
    required String confirmationsJson,
    required String awardedJson,
    required double distanceKm,
    required double co2PerRider,
    required String meetingPlace,
    required String vehicleNumber,
    required DateTime createdAt,
  }) : super._(
         id: id,
         driverId: driverId,
         driverName: driverName,
         fromId: fromId,
         toId: toId,
         departAt: departAt,
         seatsTotal: seatsTotal,
         seatsLeft: seatsLeft,
         ridersJson: ridersJson,
         status: status,
         confirmationsJson: confirmationsJson,
         awardedJson: awardedJson,
         distanceKm: distanceKm,
         co2PerRider: co2PerRider,
         meetingPlace: meetingPlace,
         vehicleNumber: vehicleNumber,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideDoc]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideDoc copyWith({
    Object? id = _Undefined,
    String? driverId,
    String? driverName,
    String? fromId,
    String? toId,
    DateTime? departAt,
    int? seatsTotal,
    int? seatsLeft,
    String? ridersJson,
    String? status,
    String? confirmationsJson,
    String? awardedJson,
    double? distanceKm,
    double? co2PerRider,
    String? meetingPlace,
    String? vehicleNumber,
    DateTime? createdAt,
  }) {
    return RideDoc(
      id: id is int? ? id : this.id,
      driverId: driverId ?? this.driverId,
      driverName: driverName ?? this.driverName,
      fromId: fromId ?? this.fromId,
      toId: toId ?? this.toId,
      departAt: departAt ?? this.departAt,
      seatsTotal: seatsTotal ?? this.seatsTotal,
      seatsLeft: seatsLeft ?? this.seatsLeft,
      ridersJson: ridersJson ?? this.ridersJson,
      status: status ?? this.status,
      confirmationsJson: confirmationsJson ?? this.confirmationsJson,
      awardedJson: awardedJson ?? this.awardedJson,
      distanceKm: distanceKm ?? this.distanceKm,
      co2PerRider: co2PerRider ?? this.co2PerRider,
      meetingPlace: meetingPlace ?? this.meetingPlace,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideDocUpdateTable extends _is.UpdateTable<RideDocTable> {
  RideDocUpdateTable(super.table);

  _is.ColumnValue<String, String> driverId(String value) => _is.ColumnValue(
    table.driverId,
    value,
  );

  _is.ColumnValue<String, String> driverName(String value) => _is.ColumnValue(
    table.driverName,
    value,
  );

  _is.ColumnValue<String, String> fromId(String value) => _is.ColumnValue(
    table.fromId,
    value,
  );

  _is.ColumnValue<String, String> toId(String value) => _is.ColumnValue(
    table.toId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> departAt(DateTime value) =>
      _is.ColumnValue(
        table.departAt,
        value,
      );

  _is.ColumnValue<int, int> seatsTotal(int value) => _is.ColumnValue(
    table.seatsTotal,
    value,
  );

  _is.ColumnValue<int, int> seatsLeft(int value) => _is.ColumnValue(
    table.seatsLeft,
    value,
  );

  _is.ColumnValue<String, String> ridersJson(String value) => _is.ColumnValue(
    table.ridersJson,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> confirmationsJson(String value) =>
      _is.ColumnValue(
        table.confirmationsJson,
        value,
      );

  _is.ColumnValue<String, String> awardedJson(String value) => _is.ColumnValue(
    table.awardedJson,
    value,
  );

  _is.ColumnValue<double, double> distanceKm(double value) => _is.ColumnValue(
    table.distanceKm,
    value,
  );

  _is.ColumnValue<double, double> co2PerRider(double value) => _is.ColumnValue(
    table.co2PerRider,
    value,
  );

  _is.ColumnValue<String, String> meetingPlace(String value) => _is.ColumnValue(
    table.meetingPlace,
    value,
  );

  _is.ColumnValue<String, String> vehicleNumber(String value) =>
      _is.ColumnValue(
        table.vehicleNumber,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideDocTable extends _is.Table<int?> {
  RideDocTable({super.tableRelation}) : super(tableName: 'ride_doc') {
    updateTable = RideDocUpdateTable(this);
    driverId = _is.ColumnString(
      'driverId',
      this,
    );
    driverName = _is.ColumnString(
      'driverName',
      this,
    );
    fromId = _is.ColumnString(
      'fromId',
      this,
    );
    toId = _is.ColumnString(
      'toId',
      this,
    );
    departAt = _is.ColumnDateTime(
      'departAt',
      this,
    );
    seatsTotal = _is.ColumnInt(
      'seatsTotal',
      this,
    );
    seatsLeft = _is.ColumnInt(
      'seatsLeft',
      this,
    );
    ridersJson = _is.ColumnString(
      'ridersJson',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    confirmationsJson = _is.ColumnString(
      'confirmationsJson',
      this,
    );
    awardedJson = _is.ColumnString(
      'awardedJson',
      this,
    );
    distanceKm = _is.ColumnDouble(
      'distanceKm',
      this,
    );
    co2PerRider = _is.ColumnDouble(
      'co2PerRider',
      this,
    );
    meetingPlace = _is.ColumnString(
      'meetingPlace',
      this,
    );
    vehicleNumber = _is.ColumnString(
      'vehicleNumber',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RideDocUpdateTable updateTable;

  late final _is.ColumnString driverId;

  late final _is.ColumnString driverName;

  late final _is.ColumnString fromId;

  late final _is.ColumnString toId;

  late final _is.ColumnDateTime departAt;

  late final _is.ColumnInt seatsTotal;

  late final _is.ColumnInt seatsLeft;

  late final _is.ColumnString ridersJson;

  late final _is.ColumnString status;

  late final _is.ColumnString confirmationsJson;

  late final _is.ColumnString awardedJson;

  late final _is.ColumnDouble distanceKm;

  late final _is.ColumnDouble co2PerRider;

  late final _is.ColumnString meetingPlace;

  late final _is.ColumnString vehicleNumber;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    driverId,
    driverName,
    fromId,
    toId,
    departAt,
    seatsTotal,
    seatsLeft,
    ridersJson,
    status,
    confirmationsJson,
    awardedJson,
    distanceKm,
    co2PerRider,
    meetingPlace,
    vehicleNumber,
    createdAt,
  ];
}

class RideDocInclude extends _is.IncludeObject {
  RideDocInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideDoc.t;
}

class RideDocIncludeList extends _is.IncludeList {
  RideDocIncludeList._({
    _is.WhereExpressionBuilder<RideDocTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideDoc.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideDoc.t;
}

class RideDocRepository {
  const RideDocRepository._();

  /// Returns a list of [RideDoc]s matching the given query parameters.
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
  Future<List<RideDoc>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDocTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDocTable>? orderBy,
    _is.OrderByListBuilder<RideDocTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideDoc>(
      where: where?.call(RideDoc.t),
      orderBy: orderBy?.call(RideDoc.t),
      orderByList: orderByList?.call(RideDoc.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideDoc]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideDoc.t`.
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
  _ida.Stream<List<RideDoc>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDocTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDocTable>? orderBy,
    _is.OrderByListBuilder<RideDocTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideDoc>(
      where: where?.call(RideDoc.t),
      orderBy: orderBy?.call(RideDoc.t),
      orderByList: orderByList?.call(RideDoc.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideDoc] matching the given query parameters.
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
  Future<RideDoc?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDocTable>? where,
    int? offset,
    _is.OrderByBuilder<RideDocTable>? orderBy,
    _is.OrderByListBuilder<RideDocTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideDoc>(
      where: where?.call(RideDoc.t),
      orderBy: orderBy?.call(RideDoc.t),
      orderByList: orderByList?.call(RideDoc.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideDoc] by its [id] or null if no such row exists.
  Future<RideDoc?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideDoc>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideDoc]s in the list and returns the inserted rows.
  ///
  /// The returned [RideDoc]s will have their `id` fields set.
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
  Future<List<RideDoc>> insert(
    _is.DatabaseSession session,
    List<RideDoc> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideDoc>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideDoc] and returns the inserted row.
  ///
  /// The returned [RideDoc] will have its `id` field set.
  Future<RideDoc> insertRow(
    _is.DatabaseSession session,
    RideDoc row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideDoc>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideDoc]s in the list and returns the resulting rows.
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
  /// The returned [RideDoc]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideDoc>> upsert(
    _is.DatabaseSession session,
    List<RideDoc> rows, {
    required _is.ColumnSelections<RideDocTable> conflictColumns,
    _is.ColumnSelections<RideDocTable>? updateColumns,
    _is.WhereExpressionBuilder<RideDocTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideDoc>(
      rows,
      conflictColumns: conflictColumns(RideDoc.t),
      updateColumns: updateColumns?.call(RideDoc.t),
      updateWhere: updateWhere?.call(RideDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideDoc] and returns the resulting row.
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
  /// The returned [RideDoc] will have its `id` field set.
  Future<RideDoc?> upsertRow(
    _is.DatabaseSession session,
    RideDoc row, {
    required _is.ColumnSelections<RideDocTable> conflictColumns,
    _is.ColumnSelections<RideDocTable>? updateColumns,
    _is.WhereExpressionBuilder<RideDocTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideDoc>(
      row,
      conflictColumns: conflictColumns(RideDoc.t),
      updateColumns: updateColumns?.call(RideDoc.t),
      updateWhere: updateWhere?.call(RideDoc.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideDoc]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideDoc>> update(
    _is.DatabaseSession session,
    List<RideDoc> rows, {
    _is.ColumnSelections<RideDocTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideDoc>(
      rows,
      columns: columns?.call(RideDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideDoc]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideDoc> updateRow(
    _is.DatabaseSession session,
    RideDoc row, {
    _is.ColumnSelections<RideDocTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideDoc>(
      row,
      columns: columns?.call(RideDoc.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideDoc] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideDoc?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideDocUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideDoc>(
      id,
      columnValues: columnValues(RideDoc.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideDoc]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideDoc>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideDocUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideDocTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDocTable>? orderBy,
    _is.OrderByListBuilder<RideDocTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideDoc>(
      columnValues: columnValues(RideDoc.t.updateTable),
      where: where(RideDoc.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideDoc.t),
      orderByList: orderByList?.call(RideDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideDoc]s in the list and returns the deleted rows.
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
  Future<List<RideDoc>> delete(
    _is.DatabaseSession session,
    List<RideDoc> rows, {
    _is.OrderByBuilder<RideDocTable>? orderBy,
    _is.OrderByListBuilder<RideDocTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideDoc>(
      rows,
      orderBy: orderBy?.call(RideDoc.t),
      orderByList: orderByList?.call(RideDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideDoc].
  Future<RideDoc> deleteRow(
    _is.DatabaseSession session,
    RideDoc row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideDoc>(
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
  Future<List<RideDoc>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideDocTable> where,
    _is.OrderByBuilder<RideDocTable>? orderBy,
    _is.OrderByListBuilder<RideDocTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideDoc>(
      where: where(RideDoc.t),
      orderBy: orderBy?.call(RideDoc.t),
      orderByList: orderByList?.call(RideDoc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDocTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideDoc>(
      where: where?.call(RideDoc.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideDoc] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideDocTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideDoc>(
      where: where(RideDoc.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
